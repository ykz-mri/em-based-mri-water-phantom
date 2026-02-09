# em-based-mri-water-phantom
Simulation scripts for an EM-derived structural tissue water fraction phantom used for MRI evaluation (manuscript under peer review).
# EM-derived Numerical MRI Phantom for Myelin Water Fraction (MWF) Evaluation

This repository contains the **test scripts** used for the research presented in:  
> **"A Structural Tissue Water Fraction Phantom Derived from Electron Microscopy for Simulation-Based Evaluation in MRI"**

## ⚠️ Disclaimer
This code is provided as a **test script for research purposes only**. It was developed to generate and analyze the results presented in the associated manuscript. 
- **No Guarantee**: The operation and accuracy of these scripts are not guaranteed for any other environment or application.
- **As-Is**: The authors are not responsible for any issues or damages arising from the use of this code.

## Prerequisites

### 1. BlochSolver (Required for Phantom Simulation)
The numerical phantom and signal generation components of this project specifically require **BlochSolver**.  
- BlochSolver is a GPU-optimized MRI simulator developed by Kose K, et al.
- This software is necessary to execute the simulation using the configuration files (`.txt`) provided in this repository.

### 2. MATLAB
- Developed and tested with **MATLAB 2024a**.
- Requires the **Optimization Toolbox** (for `lsqnonneg` fitting).

## Methodology Summary

[cite_start]The CNS tissue is modeled with three compartments using EM-derived structural fractions:
- **Myelin (My)**: $T_1 = 350$ ms, $T_2 = 10$ ms, $PD = 29\%$
- **Axons (Ax)**: $T_1 = 850$ ms, $T_2 = 40$ ms, $PD = 41\%$
- **Intra-/Extracellular (IE)**: $T_1 = 2800$ ms, $T_2 = 130$ ms, $PD = 30\%$

The simulated MWF is calculated via Non-Negative Least Squares (NNLS) fitting as the short-$T2^*$ component:

$$MWF = \frac{A_{My}}{A_{My} + A_{Ax} + A_{IE}}$$

## Citation
Please cite the following paper if you use this framework:
*Ohshiro R, Kanazawa Y, Haga A, et al. A Structural Tissue Water Fraction Phantom Derived from Electron Microscopy for Simulation-Based Evaluation in MRI. [Insert Journal/Year]*

## License
This project is licensed under the MIT License - see the LICENSE file for details.
