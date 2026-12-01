'''
Puzzle Cube Solver

Courtesy of "GPT Sol Latest" 27 November 2026

My Prompt:
    "Provide the Python code to solve a polycube packing puzzle. An example
    would be the "Soma" cube, where a set of polycube shapes must be arranged to 
    fit inside and completely fill a 3X3X3 volume."

I have added other puzzle designs, but please don't share with an unspecifed
number of people

David O'Connor
28 November 2026

'''

from itertools import combinations, permutations, product

def orientations(cells):
    """Return all distinct orientations under proper 3D rotations."""
    result = set()

    for axes in permutations(range(3)):
        inversions = sum(a > b for a, b in combinations(axes, 2))
        parity = (-1) ** inversions

        for signs in product((-1, 1), repeat=3):
            # A determinant of +1 means a rotation, not a reflection.
            if parity * signs[0] * signs[1] * signs[2] != 1:
                continue

            rotated = [
                tuple(signs[i] * cell[axes[i]] for i in range(3))
                for cell in cells
            ]
            lows = [min(cell[i] for cell in rotated) for i in range(3)]
            normalized = tuple(sorted(
                tuple(cell[i] - lows[i] for i in range(3))
                for cell in rotated
            ))
            result.add(normalized)

    return sorted(result)


def solve_packing(size, pieces):
    """Return {(x, y, z): piece_name} for one solution, or None.

    size is (width, height, depth).
    pieces maps each unique piece name to its local cube coordinates.
    Give identical physical pieces different names.
    """
    if len(size) != 3 or any(d <= 0 for d in size):
        raise ValueError("Expected three positive box dimensions.")

    pieces = {name: tuple(cells) for name, cells in pieces.items()}
    for name, cells in pieces.items():
        if not cells or len(set(cells)) != len(cells):
            raise ValueError(f"Piece {name!r} is empty or has duplicate cells.")

    box = list(product(*(range(d) for d in size)))
    if sum(map(len, pieces.values())) != len(box):
        return None

    cell_index = {cell: i for i, cell in enumerate(box)}

    # One constraint per box cell, followed by one per physical piece.
    constraint_count = len(box) + len(pieces)
    rows_by_constraint = [[] for _ in range(constraint_count)]
    placements = []

    for piece_column, (name, shape) in enumerate(pieces.items(), start=len(box)):
        for shape_rotation in orientations(shape):
            extent = tuple(
                1 + max(cell[i] for cell in shape_rotation)
                for i in range(3)
            )
            offsets = [range(d - e + 1) for d, e in zip(size, extent)]

            for ox, oy, oz in product(*offsets):
                cells = tuple(
                    (x + ox, y + oy, z + oz) for x, y, z in shape_rotation
                )
                columns = [piece_column] + [cell_index[cell] for cell in cells]
                mask = sum(1 << column for column in columns)

                row = len(placements)
                placements.append((mask, name, cells))
                for column in columns:
                    rows_by_constraint[column].append(row)

    def search(remaining):
        if remaining == 0:
            return []

        best = None
        unchecked = remaining
        while unchecked:
            bit = unchecked & -unchecked
            unchecked ^= bit
            column = bit.bit_length() - 1

            # A placement is legal only if all its constraints remain open.
            candidates = [
                row for row in rows_by_constraint[column]
                if (placements[row][0] & remaining) == placements[row][0]
            ]
            if not candidates:
                return None
            if best is None or len(candidates) < len(best):
                best = candidates

        for row in best:
            solution = search(remaining ^ placements[row][0])
            if solution is not None:
                return [row] + solution
        return None

    solution = search((1 << constraint_count) - 1)
    if solution is None:
        return None

    return {
        cell: placements[row][1]
        for row in solution
        for cell in placements[row][2]
    }

'''SOMA is the sample provided by GPT Sol'''
SOMA = {
    "V": [(0, 0, 0), (1, 0, 0), (0, 1, 0)],
    "L": [(0, 0, 0), (1, 0, 0), (2, 0, 0), (0, 1, 0)],
    "T": [(0, 0, 0), (1, 0, 0), (2, 0, 0), (1, 1, 0)],
    "Z": [(0, 0, 0), (1, 0, 0), (1, 1, 0), (2, 1, 0)],
    "P": [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1)],
    "A": [(0, 0, 0), (1, 0, 0), (1, 1, 0), (1, 1, 1)],
    "B": [(0, 0, 0), (1, 0, 0), (1, 1, 0), (1, 1, -1)],
}

'''
Following are some additional designs, demonstrating that the code really works.


Design and Copyright 石野恵一郎 (ISHINO Keiichiro) (2001).
https://puzzlewillbeplayed.com/333/Sextet9/
3x3x3 "9 Solutions"
'''
SEXTET9 = {
    "A": [(0, 0, 0), (0, 1, 0), (0, 2, 0), (1, 0, 0), (0, 0, 1) ],
    "B": [(0, 0, 0), (0, 1, 0), (0, 2, 0), (0, 1, 1), (1, 1, 0) ],
    "C": [(0, 0, 0), (0, 1, 0), (1, 0, 0), (1, 1, 0), (0, 0, 1) ],
    "D": [(0, 0, 0), (0, 1, 0), (0, 2, 0), (1, 0, 0), (1, 1, 0), (0, 0, 1) ],
    "E": [(0, 0, 0), (0, 1, 0), (0, 2, 0), (1, 0, 0), (2, 0, 0), (0, 0, 1) ]
}

'''
Design and Copyright Jacques Haubrich
https://puzzlewillbeplayed.com/444/HaubrichsCube/
4x4x4 "1 solution"
'''
HAUBRICH = {
    "A": [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 0, 1) ],
    "B": [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 1, 1) ],
    "C": [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 2, 1) ],
    "D": [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 3, 1) ],
    
    "E": [(0, 0, 0), (1, 1, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 0, 1) ],
    "F": [(0, 0, 0), (1, 1, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 1, 1) ], 
    "G": [(0, 0, 0), (1, 1, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 2, 1) ],
    
    "H": [(0, 0, 0), (1, 2, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 0, 1) ],            
    "I": [(0, 0, 0), (1, 2, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 1, 1) ],  
    
    "J": [(0, 0, 0), (1, 3, 0), (0, 1, 0), (0, 2, 0), (0, 3, 0), (0, 0, 1) ],
    
    "K": [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 1, 1) ] 
}

'''
Clione-1   Design and Copyright 植松峰幸 (Mineyuki Uyematsu) (2010)
https://puzzlewillbeplayed.com/333/Clione/1/
3x3x3 1 solution
'''
CLIONE1 = {
    "A": [ (0, 0, 0), (0, 1, 0), (1, 1, 0), (2, 1, 0), (2, 1, 1), (2, 2, 1) ],
    "B": [ (0, 1, 0), (0, 1, 1), (0, 2, 1), (1, 1, 0), (2, 1, 0), (2, 0, 0) ],
    "C": [ (0, 0, 0), (0, 1, 0), (0, 2, 0), (1, 2, 0), (2, 2, 0) ],
    "D": [ (0, 0, 0), (0, 1, 0), (0, 2, 0), (1, 2, 0), (2, 2, 0) ],
    "E": [ (0, 2, 0), (1, 2, 0), (1, 1, 0), (1, 0, 0), (2, 0, 0) ]
}

if __name__ == "__main__":
    width, height, depth = size = (3, 3, 3)
    board = solve_packing(size, CLIONE1)

    if board is None:
        print("No solution.")
    else:
        for z in range(depth):
            print(f"Layer z={z}")
            for y in range(height):
                print(" ".join(board[x, y, z] for x in range(width)))
            print()