# StepSyn 2.0 - Simulator of Sexually Transmitted Infections with EPidemiological SYNergies

## Overview

**StepSyn** - Simulator of **S**exually **T**ransmitted Infections with **Ep**idemiological **Syn**ergies - version 2.0 is a simulator written in R, intended to simulate epidemics of **sexually transmitted infections** (STI), while exploring the epidemiological synergies between the several pathogens. The population is divided in males and females, who can have marital/**long term** or **short term** sexual links/relationships. The tendency to form short term links varies between individuals following a **power law distribution**. Commercial Sex Workers (CSW) and **Men Who Have Sex With Men (MSM)**, including bisexual links, are also modelled.  

The STIs currently implemented are **HIV** (with independent modelling of **HIV-1** and **HIV-2**), **Herpes Simplex Virus Type 2 (HSV-2)**, **Syphilis**, **Chancroid**, **Gonorrhoea** and **Chlamydia**. All these STIs are modelled with explicit representation of their **stages** and **substages**. **Relapses**, **recurrences** and their underlying symptoms, such as **genital** or **anal ulcers** or **discharge**, are explicitly represented. The simulator models the synergistic effects between STIs, namely the **co-factor effects** of genital ulcers and discharge on HIV transmission probability on a per-sexual act basis, and the **effects of HIV infection** on length and frequency of ulcers. **Male circumcision** and **condom use** are also taken into account. **Treatment** of all STIs, including **Anti-Retroviral Therapy (ART)** of HIV is included.

The default parameter values have been set based on thorough literature reviews. The simulator permits the definition and testing of **public health interventions** directed at condom use, treatment of bacterial STIs or HIV, or behavioural changes, to reduce the incidences of HIV and other STIs. It includes **pre-defined plots** and printouts that show the properties of the sexual network, the natural history of STIs and the course of epidemics.

## Scientific background

The current version, 2.0, is the first version to be in a public repository and also the first to have published articles describing it in detail. These publications are our [XXX Main Preprint Article](#prepr) and the [XXX Main Published Article](#publ).  

The current version uses power law distributions of preferred degree. These distributions were parameterised by mathematical analysis performed by Pieter Libin, applying maximum likelihood methods ([Clauset et al. 2009](#clau)) to the behavioural data obtained in the 4 Cities Study ([Buvé et al. 2001](#buve); [Ferry et al. 2001](#ferry)). 

Prior to the current version, version 1.0 already used its main sexual network, HIV and other STIs capabilities, albeit not in the current form, and not being thoroughly described in the literature. Version 1.0 was studied by Diana Hendrickx and colleagues and its capabilities and epidemiological predictions regarding epidemics of HIV-1 and HSV-2 were compared to the simulator Simpact 1.0 ([Hendrickx et al. 2021](#hendr)).

## System requirements

StepSyn 2.0 requires [R version 4.1.0](#r410) or later and [RStudio version 2023.12.1](#rstud) or later to run. It can be run from the console without RStudio too. In addition to the more general R packages, it requires the installation of the following ones: **graphics**, **grDevices**, **plot3D**. A normal personal computer is enough to run the simulator. StepSyn 2.0 has been extensively tested within Windows (with more testing done with Windows 10 Enterprise, but also with other Windows versions). It has not been tested in other operating systems, but in all likelihood it will run if they support R and RStudio.

## Installation

To install the simulator, you should first create a folder called "**Stepsyn**" in the root of your computer. You can use another folder name too, although that will need a small change in the code. Then, copy all the files that are in the **Stepsyn folder of the repository** to your folder. You can copy also the files that are in the root of the repository.  

You then enter RStudio, and can edit the source files of the simulator (files with the .R and .txt extensions). Make sure that your RStudio has the R packages listed in the previous section installed.

## Repository structure

The repository structure is very simple. It has a root folder with only the **documentation files**: [README.md](README.md), [CITATION.cff](CITATION.cff), [LICENSE.txt](LICENSE.txt) and [User Manual](User_Manual_v12.pdf). And it has a **Stepsyn** folder with all source files, tables and plot files. The source files are either files with the .R extension, which are **runnable files** and **files with functions**, files with the .txt extension, which are also R files containing **parameter definitions** and settings, and .pdf files with plots. The database file is **tab4cs_yaounde.txt**. The plot files are PDF files with the .pdf extension.

## Running the simulator

To run the simulator, you enter RStudio and open the file **stepsyn.R**. This is the main simulation file, the one that calls all the functions defined in the other R files. You run Stepsyn 2.0 by simply running this file.  

However, before running, you should first look into some control parameters. First, in the stepsyn.R file itself, see the first instruction. It is **stepsyn.working.directory <- "C:/Stepsyn"**. If you have installed the simulator in a folder with other name, replace the folder name in the instruction above.  

You then edit the file **par_control.txt**. This is the main control parameter file. The parameter **N.sims** defines the number of simulation runs. For the first experiment, you can assign it to 1, so that it runs fast. The parameters **years.sim** and **weekly.steps** define how many time steps will be run. For example, setting them to 30 years and TRUE, respectively, means that each simulation run will have a 30 years timespan and 52 weekly time steps per year, or 1560 weekly steps.  

After setting N.sims <- 1, and saving changes, you can run the stepsyn.R file. While running, it will display on the console the time step being run (by multiples of 20). It will take a few minutes. In the end, a message is displayed, acknowledging the end of all simulation runs (in this case, only 1).

The run automatically generates plots in .PDF format, overwriting the existing plot files. For example, **pl_PrevPopul.pdf** shows the population size over time, discriminated per population categories, the population structure (proportions of the population categories) and demographic rates of change over time. The file **pl_PrevHIVs.pdf** shows HIV prevalences and incidences over time per population category, for both HIV-1 and HIV-2.

## Input parameters

The input parameters are all defined and assigned to their default values in files with names **par_\*.txt**. You can change their assignments by editing the files in either RStudio or Notepad.  

StepSyn 2.0 is complex and depends on many parameters. Therefore I strongly recommend that you first work with the default values of all parameters, only gradually testing other values for them, prefereably one at a time.  

Many parameter files have comments explaining what are the algorithms used, and when their values are set based on a literature review, what are the literary sources supporting such choices. All the literary sources referred to can be found in the reference lists of both our [XXX Main Preprint Article](#prepr) and the [XXX Main Published Article](#publ).

The most important parameter file is **par_control.txt**. There you can find the parameters **N.sims**, **years.sim** and **weekly.steps**, already referred to in the last section.  

The other parameters are explained in the [User Manual](User_Manual_v12.pdf), in the [XXX Main Preprint Article](#prepr) and in the [XXX Main Published Article](#publ).

## Output

StepSyn 2.0 generates many different pre-defined plots. Some of them are **basic plots**, generated whenever a simulation is run. Others are **HIV monitoring plots**. Others are **special plots**. In addition, the simulator can print many data and statistics in the RStudio console.  

All these outputs are explained in the [User Manual](User_Manual_v12.pdf), in the [XXX Main Preprint Article](#prepr) and in the [XXX Main Published Article](#publ).


## Documentation

In the GitHub root folder of StepSyn 2.0 you can find the current file, [README.md](README.md), the transcript of the license, [LICENSE.txt](LICENSE.txt), and the citation in YAML format, [CITATION.cff](CITATION.cff).  

You can also find there the [User Manual](User_Manual_v12.pdf).  

A detailed review of the parameters and algorithms, as well a discussion of the choices based for parameter values, including their support in existing literature, is in our [XXX Main Preprint Article](#prepr) and in our [XXX Main Published Article](#publ).  


## Citation

If you use this simulator in your research, please cite the software as follows:  

Sousa, João Dinis de (2026). *StepSyn 2.0: Simulator of Sexually Transmitted Infections with Epidemiological Synergies* (Version 2.0) [Computer software]. Zenodo. <https://doi.org/10.5281/zenodo.XXXXXXX>. Source code: <https://github.com/jdsousa/StepSyn>.  

Please, cite also the article describing the simulator, as follows:  

xxx published article  

## Authors

Sousa, João Dinis de <sup>1,2</sup>

**1** Clinical and Epidemiological Virology, Department of Microbiology and Immunology, Rega Institute for Medical Research, KU Leuven, Leuven, Belgium  

**2** Global Health and Tropical Medicine (GHTM), Unidade de Microbiologia Médica, Instituto de Higiene e Medicina Tropical, Universidade Nova de Lisboa, Lisbon, Portugal  

ORCID: <https://orcid.org/0000-0002-7604-3109>

## Acknowledgements

The author is indebted to Professor Viktor Müller (ELTE Computational Virology Lab, Institute of Biology, ELTE Eötvös Loránd University, Budapest, Hungary) for having written a simulator that was the precursor of the present one, and to Professor Pieter Libin (Artificial Intelligence Lab, Department of Computer Science, Vrije Universiteit Brussel, Brussels, Belgium) for having contributed with the mathematical calculations necessary to calibrate crucial parameters used in it. The author is further indebted to both of them and to Professor Anne-Mieke Vandamme (Clinical and Epidemiological Virology, Department of Microbiology and Immunology, Rega Institute for Medical Research, KU Leuven, Leuven, Belgium) for critical contributions to the algorithms used in the simulator and to the joint articles that describe it. The author gratefully acknowledges the contribution of Professor Anne Buvé (Instituut voor Tropische Geneeskunde, Antwerpen, Belgium) for having shared unpublished behavioural tables used in StepSyn 2.0.  

The author is grateful to Diana Hendrickx (Universiteit Hasselt, Belgium) for having developed a study comparing an early version of StepSyn with the simulator Simpact 1.0, and to Niel Hens and Wim Delva (Universiteit Hasselt, Belgium) for helpful discussions on the structure and implementation of the model. The author is further grateful to Teresa Avelar, Donald William Cameron (University of Ottawa, Canada), Lawrence Corey (University of Washington, USA), Ronald Gray (John Hopkins University, USA), Richard Hayes (London School of Hygiene and Tropical Medicine, UK), James Hughes (University of Washington, USA), Katharine Looker (University of Bristol, UK), Timothy Mastro (University of North Carolina, USA), Fernanda Pereira (Instituto de Higiene e Medicina Tropical, Portugal), and Maria Wawer (Columbia University, USA) for useful discussions.


## License

The license applying to the simulator is the General Public License 3.0 or later. A copy is stored in the file [LICENSE.txt](LICENSE.txt).

## Contact

For any queries related to StepSyn, contact me at:  

Email:  <joao.sousa@kuleuven.be>,  <j.d.sousa@sapo.pt>  

Phone:  +351 919950643


## References  

<a id="prepr"> xxx biorxiv article </a>  

<a id="publ"> xxx published article </a>  

<a id="clau"> Clauset, A., Shalizi, C. R. & Newman, M. E. J. Power law distributions in empirical data. SIAM Rev. 51, 661–703 (2009). </a>  

<a id="buve"> Buvé, A. et al. The multicentre study on factors determining the differential spread of HIV in four African cities: Summary and conclusions. AIDS 15(Suppl 4), S127–S131 (2001). </a>  

<a id="ferry"> Ferry, B. et al. Comparison of key parameters of sexual behaviour in four African urban populations with different levels of HIV infection. AIDS 15(Suppl 4), S41–S50 (2001). </a>  

<a id="hendr"> Hendrickx, D. M. et al. Comparison of two simulators for individual based models in HIV epidemiology in a population with HSV 2 in Yaoundé (Cameroon). Sci. Rep. 11, 14696 <https://www.nature.com/articles/s41598-021-94289-z> (2021). </a>

<a id="r410"> R Core Team. R: A Language and Environment for Statistical Computing. <https://www.R-project.org> (R Foundation for Statistical Computing, 2026). </a>  

<a id="rstud"> Posit team (2024). RStudio: Integrated Development Environment for R. Posit Software, PBC, Boston, MA. URL
  <http://www.posit.co/>. </a>  

