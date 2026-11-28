/*
3D Puzzle Generator
David O'Connor 2025

Under Preferences->Advanced, you *got* to set 3D Rendering to "Manifold."  This feature is only 
available from from versions of OpenSCAD downloaded from "Development Snapshots" on the OpenSCAD
download page. Otherwise rendering time will be unacceptably long.
*/

which_model = 7; // [1, 2, 3, 4, 5, 6, 7]
unit_size = 20;
fillet_radius = 1;
erode_amount = 0.08;

/*[Hidden]*/
$fs = 0.1;
epsilon = 0.001;

//////////////////////////////////////////////////////////////////////////////////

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
    ]

];
   

//////////////////////////////////////////////////////////////////////////////////////

    
parts = multi_parts[which_model];
for (part=parts) echo(part);
parts_per_row = ceil(sqrt(len(parts)));
max_dim_units = max(flatten(parts)) + 1;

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