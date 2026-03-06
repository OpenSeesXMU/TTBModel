# Reproducibility Package for the Train–Track–Bridge Dynamic Analysis

## Overview

This package contains the executable programs, Tcl model files, and input text files used for the numerical simulations in the manuscript. It provides two solution strategies:

- **Traditional monolithic nonlinear solution**
- **Proposed LNSD-based solution**

The main entry scripts are:

- `TTBModel_Traditional.tcl` for the traditional solution
- `TTBModel_LNSD_3.tcl` for the proposed LNSD solution

The two corresponding executables are:

- `OpenSees_Traditional.exe`
- `OpenSees_LNSD_3.exe`

## File List

### Executables

- `OpenSees_Traditional.exe`  
  Executable for the traditional monolithic nonlinear solution.

- `OpenSees_LNSD_3.exe`  
  Executable for the proposed LNSD-based solution.

### Main Tcl scripts

- `TTBModel_Traditional.tcl`  
  Main Tcl script for the traditional model.

- `TTBModel_LNSD_3.tcl`  
  Main Tcl script for the LNSD model.

### Auxiliary Tcl scripts

- `TTBModel_rail_new.tcl`  
  Auxiliary Tcl file related to the rail model.

- `TTBModel_train.tcl`  
  Tcl file related to the train model used in the traditional framework.

- `TTBModel_train_LNSD_3.tcl`  
  Tcl file related to the train model used in the LNSD framework.

### Input data files

- `ML95_L_New.txt`  
  Left rail/profile-related input data.

- `ML95_R_New.txt`  
  Right rail/profile-related input data.

- `myIrregLft.txt`  
  Left-side track irregularity input.

- `myIrregRht.txt`  
  Right-side track irregularity input.

- `UIC50Fine.txt`  
  Rail/profile-related input file.

## Recommended directory structure

Keep all files in the same directory unless you intentionally modify the file paths in the Tcl scripts.

Example:

```text
project_folder/
├── OpenSees_Traditional.exe
├── OpenSees_LNSD_3.exe
├── TTBModel_Traditional.tcl
├── TTBModel_LNSD_3.tcl
├── TTBModel_rail_new.tcl
├── TTBModel_train.tcl
├── TTBModel_train_LNSD_3.tcl
├── ML95_L_New.txt
├── ML95_R_New.txt
├── myIrregLft.txt
├── myIrregRht.txt
└── UIC50Fine.txt
```

## How to run

### 1. Traditional solution

Run the traditional model with:

```bash
OpenSees_Traditional.exe TTBModel_Traditional.tcl
```

### 2. Proposed LNSD solution

Run the proposed method with:

```bash
OpenSees_LNSD_3.exe TTBModel_LNSD_3.tcl
```

## Notes

1. The package is intended for reproducing the numerical results reported in the manuscript.
2. The user should ensure that the executable and the corresponding Tcl scripts are compatible.
3. Input files should remain in the expected relative locations unless the file paths in the scripts are updated accordingly.
4. If needed, users may inspect the Tcl files to identify model parameters, input settings, and output definitions.

## Reproducibility statement

This package includes the core computational files required to run the traditional and the proposed LNSD simulations. The traditional and LNSD results can be reproduced by executing the corresponding Tcl main scripts with their matching executables.
