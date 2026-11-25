/*
3D Puzzle Generator
David O'Connor 2025

Under Preferences->Advanced, you *got* to set 3D Rendering to "Manifold."  This feature is only 
available from from versions of OpenSCAD downloaded from "Development Snapshots" on the OpenSCAD
download page. Otherwise rendering time will be unacceptably long.
*/

// Size of the unit cube
unit_size = 16;

// Maximum anticipated dimension of part (in cube units)
max_dim_units = 3;

// Small distance for handling CSG ambiguities
epsilon = 0.001;

// Radius of rounded edges
fillet_radius = 1;

// Amount to erode part.  Useful if you have a U-shaped part, for example
erode_amount = 0.08;

// Mesh feature size
$fs = 0.1;

// The model below that you want rendered (0, 1, 2, ...)
which_model = 5;

//////////////////////////////////////////////////////////////////////////////////

multi_parts = [
// Design and Copyright 石野恵一郎 (ISHINO Keiichiro) (2001).
// https://puzzlewillbeplayed.com/333/Sextet9/
// 3x3x3 "9 Solutions"
// This design is copyrighted and therefore should not be shared online.
// 0
        [
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 0, 1] ],
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [0, 1, 1] ],
            [ [0, 0, 0], [0, 1, 0], [1, 1, 0], [0, 0, 1] ],
            [ [0, 0, 0], [0, 1, 0], [1, 0, 0], [0, 2, 0], [0, 2, 1] ],
            [ [0, 0, 0], [0, 1, 0], [0, 2, 0], [-1, 2, 0], [-1, 2, 1] ],  
            [ [0, 0, 0], [0, 0, 1], [0, 1, 0], [0, 2, 0], [1, 2, 0] ]
        ],
        
// Design and Copyright 石野恵一郎 (ISHINO Keiichiro) (2001).
// https://puzzlewillbeplayed.com/333/Quintet19/
// 3x3x3 "19 Solutions"
// 1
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
// 2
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
// 3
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
// 4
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
// 5
        [
            [ [0, 0, 0], [1, 0, 0] ],
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0] ],
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] ],
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] , [2, 1, 0] ],
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] , [2, 1, 0], [0, 2, 0] ],
            [ [0, 0, 0], [1, 0, 0], [0, 1, 0], [2, 0, 0] , [2, 1, 0], [0, 2, 0], [1, 2, 0] ]            
        ],
   
 // test pieces
        [
            [ [1, 1, 1], [0, 1, 1], [2, 1, 1], [1, 0, 1], [1, 2, 1], [1, 1, 0], [1, 1, 2] ],
            [ [0, 0, 0], [1, 0, 0], [2, 0, 0], [2, 1, 0], [2, 2, 0], [1, 2, 0], [0, 2, 0],  [0, 1, 0] ]
        ]
    ];
    
//////////////////////////////////////////////////////////////////////////////////////

    
parts = multi_parts[which_model];
parts_per_row = ceil(sqrt(len(parts)));

for (i = [0:len(parts)-1]) {
    row = floor(i / parts_per_row);
    col = i % parts_per_row;
    translate([unit_size * col * 1.1 * max_dim_units, -unit_size * row * 1.1 * max_dim_units, 0]) {
        part = parts[i];
        add_fillet(radius=fillet_radius) {
            for (i = [0:len(part)-1]) {
                unit = part[i];
                translate([(unit_size)*unit[0], (unit_size)*unit[1], (unit_size)*unit[2] ]) {
                    cube(size = unit_size+epsilon);
                }
            }
        }
     }
 }
 
 // adds a fillet to the part that follows 
 module add_fillet(radius = 1) {
    minkowski() {
        difference() {
            big_thing();
            minkowski() {
                difference() {
                    big_thing();
                    children();
                }
                sphere(r = radius + erode_amount);
            }
        }
        sphere(r = radius);
    }
}

// an arbitrary object that can enclose the biggest part
module big_thing() {
    cube(size = unit_size*2*max_dim_units+1, center = true);
}


