# Reproducibility and execution management

## Overview
The workflow was developed with an emphasis on consistent execution, dependency management, 
configurable computational resources and accessible organisation of analysis outputs.



## Software and dependency management
Individual processing steps use dedicated **Conda environments** to manage their software dependencies, providing isolation of dependencies between processing stages and independent management of software requirements.

External software dependencies are additionally organised within a dedicated `tools/` directory, 
with executable paths referenced by the main workflow.

Supporting Bash and R scripts are maintained separately in the `bin/` directory.

### Alternative containerised execution

An alternative **Docker-based execution** configuration is available for one of the processing stages.

This provides users with an alternative to Conda-based execution for that stage. 
The Docker implementation is maintained in a separate Git branch.



## Output organisation

A **centralised output structure** was implemented to improve accessibility and simplify result inspection.

By default, Nextflow executes individual processes in separate working directories. 
Symbolic links are used to bring relevant intermediate and final output files together in a common results directory.
This approach provides easier inspection of outputs by laboratory users. The original process working directories are retained separately from the organised output structure.



## Computational resource management
Computational resources are configurable through the Nextflow configuration file.

Resource requirements can be adjusted according to the needs of individual processing stages, including:

- CPU allocation
- Memory requirements
- Maximum execution time


## Workflow development and version control
Git was used throughout workflow development to track source code changes and support iterative development.
