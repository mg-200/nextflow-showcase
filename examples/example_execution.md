# Example workflow execution

## Overview

This document illustrates the execution process of the Nextflow workflow. 
The commands and paths below are illustrative and do not represent the confidential implementation.

## 1. Execution requirements

The workflow relies on external software dependencies. Before execution, the required software must be downloaded and placed in the designated `tools/` directory.

An alternative Docker-based implementation is available for one processing stage through a separate Git branch.

## 2. Input preparation

Required reference files must be downloaded and placed in `input/`. Input files must follow the naming conventions required by the workflow and must be placed in `input/`. 

## 3. Workflow configuration

Computational resources are configured through the Nextflow configuration file (`nextflow.config`).
The following settings can be adjusted:

- CPU allocation
- Memory requirements
- Maximum execution time

## 4. Launching the workflow
   
To start the analysis, launch the workflow in a `tmux` session.

```
module load Nextflow
nextflow run main.nf --sample YOUR_SAMPLE --replicate YOUR_REPLICATE –c nextflow.config -work-dir results
```

The screenshot below shows an example workflow execution.

<img src="Nextflow_tmux.png" alt="Nextflow tmux" width="600">

## 5. Output organisation
   
Relevant intermediate and final output files are made accessible through a centralised directory using symbolic links (the first work folder in `results`).
The original Nextflow working directories are retained separately.

Note: This document illustrates the general execution approach. Actual commands, configuration settings and input requirements are not included due to confidentiality restrictions.
