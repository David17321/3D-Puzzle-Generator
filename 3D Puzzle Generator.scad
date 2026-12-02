/*
3D Puzzle Generator
David O'Connor 2025-2026

Under Preferences->Advanced, you *got* to set 3D Rendering to "Manifold."  This feature is only 
available from from versions of OpenSCAD downloaded from "Development Snapshots" on the OpenSCAD
download page. Otherwise rendering time will be unacceptably long.
*/

/*[Puzzle]*/
wm = "Sextet9 3x3x3 cube"; // ["Fit Test","Sextet9 3x3x3 cube","Quintet19 3x3x3 cube","Magic Cube 3x3x3","Diabolical 3x3x3 cube","Haubrich's Cube 4x4x4","Hooked Cube 3x3x3", "Clione-1 height 5 x diam 3√2 Cylinder","Even Packing 4x4x4 cube"]

unit_size = 20;
fillet_radius = 1.1;
erode_amount = 0.08;

/*[Box]*/
create_storage_box = true;
wall_thickness = 3;
top_bottom_thickness = 2;
gap = 0.1;
lid_fraction = 0.25;
interior_clearance = 0.3;
overlap_factor = 0.75;

/*[Hidden]*/
$fs = 0.1;
epsilon = 0.001;

//////////////////////////////////////////////////////////////////////////////////

names = [
         "Fit Test", 
         "Sextet9 3x3x3 cube",
         "Quintet19 3x3x3 cube", 
         "Magic Cube 3x3x3", 
         "Diabolical 3x3x3 cube", 
         "Haubrich's Cube 4x4x4", 
         "Hooked Cube 3x3x3", 
         "Cylinder Rice Box height 5 x diam 3√2 Cylinder",
         "Even Packing 4x4x4 cube"
        ];

which_model = find_string(names, wm);
echo (str("\n******   ", wm, "   ******\n"));

multi_parts = [

// test pieces
    [
        [ [1, 1, 1], [0, 1, 1], [2, 1, 1], [1, 0, 1], [1, 2, 1], [1, 1, 0], [1, 1, 2] ],
        [ [0, 0, 0], [1, 0, 0], [2, 0, 0], [2, 1, 0], [2, 2, 0], [1, 2, 0], [0, 2, 0],  [0, 1, 0] ]
    ],

// Design and Copyright 石野恵一郎 (ISHINO Keiichiro) (2001).
// https://puzzlewillbeplayed.com/333/Sextet9/
// 3x3x3 "9 Solutions"
// This design is copyrighted and therefore should not be shared online.
// 1
    [
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 0, 1] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 1, 1] ],
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [0, 0, 1] ],
        [ [0, 0, 0], [0, 1, 0], [1, 0, 0], [0, 2, 0], [0, 2, 1] ],
        [ [1, 0, 0], [1, 1, 0], [1, 2, 0], [0, 2, 0], [0, 2, 1] ],  
        [ [0, 0, 0], [0, 0, 1], [0, 1, 0], [0, 2, 0], [1, 2, 0] ]
    ],
    
// Design and Copyright 石野恵一郎 (ISHINO Keiichiro) (2001).
// https://puzzlewillbeplayed.com/333/Quintet19/
// 3x3x3 "19 Solutions"
// 2
    [
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [0, 0, 1] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 1, 1], [1, 1, 0] ],
        [ [0, 0, 0], [0, 1, 0], [1, 0, 0], [1, 1, 0], [0, 0, 1] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [1, 1, 0], [0, 0, 1] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [2, 0, 0], [0, 0, 1] ]
    ],
        
// By unknown designer
// https://puzzlewillbeplayed.com/333/MagicCube/
// 3x3x3 "37 Solutions"
// 3
    [
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [1, 1, 0], [0, 0, 1] ],
        [ [0, 1, 0], [1, 1, 0], [0, 2, 0], [1, 2, 0], [0, 0, 1], [0, 1, 1] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 1, 1] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [1, 2, 0] ],  
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0] ]
    ],

// By unknown designer
// https://puzzlewillbeplayed.com/333/Diabolical/
// 3x3x3 "13 Solutions"
// 4
        [
        [ [0, 0, 0], [0, 1, 0] ],
        [ [0, 0, 0], [0, 1, 0], [1, 0, 0] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [1, 1, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [1, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [1, 1, 0], [2, 0, 0] ],  
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 0, 0], [1, 1, 0], [1, 2, 0], [2, 0, 0] ]
    ],
// By Jacques Haubrich
// https://puzzlewillbeplayed.com/444/HaubrichsCube/
// 4x4x4 "1 solution"
// 5
    [
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 0, 1] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 1, 1] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 2, 1] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 3, 1] ],
        
        [ [0, 0, 0], [1, 1, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 0, 1] ],
        [ [0, 0, 0], [1, 1, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 1, 1] ], 
        [ [0, 0, 0], [1, 1, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 2, 1] ],
        
        [ [0, 0, 0], [1, 2, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 0, 1] ],            
        [ [0, 0, 0], [1, 2, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 1, 1] ],  
        
        [ [0, 0, 0], [1, 3, 0], [0, 1, 0], [0, 2, 0], [0, 3, 0], [0, 0, 1] ],
        
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 1, 1] ]
    ],    
// "Hooked Cube" by Franz-Jozef Schulte      
// https://puzzlewillbeplayed.com/333/HookedCube/
// 3x3x3 34 solutions
// 6
    [
        [ [0, 0, 0], [1, 0, 0] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] , [2, 1, 0] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] , [2, 1, 0], [0, 2, 0] ],
        [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] , [2, 1, 0], [0, 2, 0], [1, 2, 0] ]            
    ],

// 米櫃 (Cylinder Rice Box) by 植松峰幸 (Mineyuki Uyematsu) (2004)
// https://puzzlewillbeplayed.com/Cylinder/RiceBox/
// The goal is to cram the pieces into a cylinder 5 units high by 3*sqrt(2) 
// units in diameter.
// 2 Solutions
// 7
    [
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [2, 1, 0] ],
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [2, 1, 0] ],
        [ [0, 1, 0], [1, 1, 0], [2, 1, 0], [1, 0, 0] ],
        [ [0, 1, 0], [1, 1, 0], [2, 1, 0], [1, 0, 0] ],
        
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [2, 1, 0], [3, 1, 0], [3, 0, 0] ],
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [2, 1, 0], [3, 1, 0], [3, 0, 0] ],
        [ [0, 1, 0], [1, 1, 0], [2, 1, 0], [3, 1, 0], [1, 2, 0], [2, 0, 0] ],
        [ [0, 1, 0], [1, 1, 0], [2, 1, 0], [3, 1, 0], [1, 2, 0], [2, 0, 0] ],
        [ [0, 1, 0], [0, 2, 0], [1, 1, 0], [2, 1, 0], [3, 1, 0], [3, 0, 0] ]
    ],
    
// Clione-1   by 植松峰幸 (Mineyuki Uyematsu) (2010)
// https://puzzlewillbeplayed.com/333/Clione/1/
// 3x3x3 1 solution
// 8
    [
        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [2, 1, 0], [2, 1, 1], [2, 2, 1] ],
        [ [0, 1, 0], [0, 1, 1], [0, 2, 1], [1, 1, 0], [2, 1, 0], [2, 0, 0] ],

        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [1, 2, 0], [2, 2, 0] ],
        [ [0, 2, 0], [1, 2, 0], [1, 1, 0], [1, 0, 0], [2, 0, 0] ]
    ],
    
// Even Packing 
// Design and Copyright: Bram Cohen (2010).
// https://www.puzzlewillbeplayed.com/444/EvenPacking/
// 4x4x4  1 solution
// 9
    [
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],
        [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [0, 2, 1], [1, 2, 0], [2, 2, 0] ],

        [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [1, 1, 1] ],
        [ [0, 1, 0], [0, 1, 1], [1, 1, 0], [1, 0, 0] ],

        [ [0, 0, 0], [1, 0, 0] ]     
    ]
];
   
//////////////////////////////////////////////////////////////////////////////////////
  
parts = multi_parts[which_model];
N = (len(flatten(parts))/3) ^ (1/3);
parts_per_row = ceil(sqrt(len(parts)));
max_dim_units = max(flatten(parts)) + 1;

color("cyan")
fillet(fillet_radius) erode(fillet_radius+erode_amount) 
for (i = [0:len(parts)-1]) {
    row = floor(i / parts_per_row);
    col = i % parts_per_row;
    translate([unit_size * col * 1.1 * max_dim_units, -unit_size * row * 1.1 * max_dim_units, 0]) {
        part = parts[i];
        for (i = [0:len(part)-1]) {
            unit = part[i];
            translate([(unit_size)*unit[0], (unit_size)*unit[1], (unit_size)*unit[2] ]) {
                cube(size = unit_size+epsilon);
            }
        }
     }
 }
 
 module erode(r, bounds = 1000) {
    difference() {
        cube(bounds, center = true);

        minkowski() {
            difference() {
                cube(bounds, center = true);
                children();
            }

            sphere(r = r, $fn = 32);
        }
    }
}

module fillet(r) {
    minkowski() {
        sphere(r=r, $fn=32);
        children();
    }
}

function flatten(a) =
    [for (x = a)
        if (is_list(x))
            each flatten(x)
        else
            x
    ];

if (create_storage_box) {
    translate([-0.8*N*unit_size, 0, 0]) {
        box_part(true);
    }
    translate([-2.1*N*unit_size, 0, 0]) {
        box_part(false);
    }
}

module box_part(bottom_or_top) {
    insideX = N*unit_size+interior_clearance;
    insideY = N*unit_size+interior_clearance;
    insideZ = N*unit_size+interior_clearance;

    x1 = insideX;
    y1 = insideY;
    x2 = insideX + wall_thickness - gap;
    y2 = insideY + wall_thickness - gap;   
    x3 = insideX + wall_thickness + gap;
    y3 = insideY + wall_thickness + gap;            
    x4 = insideX + 2*wall_thickness;
    y4 = insideY + 2*wall_thickness;

    z1 = top_bottom_thickness;
    z2 = z1 + insideZ * (bottom_or_top ? (1-lid_fraction) : lid_fraction);
    z3 = z2 + overlap_factor * unit_size;
    z4 = z1 + insideZ;
    z5 = z3+top_bottom_thickness; 

    b = wall_thickness * 0.75;

    color("red")
    linear_extrude(z1) {
        beveled_square([x4, y4], b, center=true);
    }

    color("yellow")
    translate([0, 0, z1]) {
        linear_extrude(z2-z1) {
            difference() {
                beveled_square([x4, y4], b, center=true);
                square([x1, y1], center=true);
            }
        }
    }

    color("green")
    translate([0, 0, z2]) {
        linear_extrude(z3-z2) {
            if (bottom_or_top) {
                difference() {
                    square([x2, y2], center=true);
                    square([x1, y1], center=true);
                } 
            } else {
                difference() {
                    beveled_square([x4, y4], b, center=true);
                    square([x3, y3], center=true);
                }
            }
        }
    }
}

module beveled_square(size, bevel, center=true) {
    offset(r=bevel) offset(delta=-bevel) square(size, center);
}

// Inside and outside fillets 
// https://www.reddit.com/r/openscad/comments/ut1n7t/quick_tip_simple_fillet_for_2d_shapes/
module double_fillet(fillet_radius) {
    offset(r=fillet_radius) offset(r=-2*fillet_radius) offset(r=fillet_radius) {
        children();
    }
}

// Returns the index of the first element in `arr` equal to `str`,
// or -1 if it isn't found.
//
//   arr   : array of strings to search
//   str   : string to look for
//   i     : starting index (optional, defaults to 0)
//
// Courtesy of Claude Opus
function find_string(arr, str, i = 0) =
    !is_list(arr) || !is_string(str) ? -1 :   // check the inputs
    i >= len(arr)                    ? -1 :   // reached the end: not found
    arr[i] == str                    ? i  :   // match found
    find_string(arr, str, i + 1);             // check the next element