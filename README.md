# StepSyn 2.0 - Simulator of Sexually Transmitted Infections with EPidemiological SYNergies

## Overview

**StepSyn** - **S**exually **T**ransmitted Infections Simulator with **Ep**idemiological **Syn**ergies - version 2.0 is a simulator written in R, intended to simulate epidemics of **sexually transmitted infections** (STI), while exploring the epidemiological synergies between the several pathogens. The population is divided in males and females, who can have marital/**long term** or **short term** sexual links/relationships. The tendency to form short term links varies between individuals following a **power law distribution**. Commercial Sex Workers (CSW) and **Men Who Have Sex With Men (MSM)**, including bisexual links, are also modelled.  

The STIs currently implemented are **HIV** (with independent modelling of **HIV-1** and **HIV-2**), **Herpes Simplex Virus Type 2 (HSV-2)**, **Syphilis**, **Chancroid**, **Gonorrhoea** and **Chlamydia**. All these STIs are modelled with explicit representation of their **stages** and **substages**. **Relapses**, **recurrences** and their underlying symptoms, such as **genital** or **anal ulcers** or **genital** or **anal discharge**, are explicitly represented. The simulator models the synergistic effects between STIs, namely the **co-factor effects** of genital ulcers and discharge on HIV transmission probability on a per-sexual act basis, and the **effects of HIV infection** on length and frequency of ulcers. **Male circumcision** and **condom use** are also taken into account. **Treatment** of all STIs, including **Anti-Retroviral Therapy (ART)** of HIV is included.

The default parameter values have been set based on thorough literature reviews. The simulator permits the definition and testing of **public health interventions** directed at condom use, treatment of bacterial STIs or HIV, or behavioural changes, to reduce the incidences of HIV and other STIs. It includes **pre-defined plots** and printouts that show the properties of the sexual network, the natural history of STIs and the course of epidemics.

## Scientific background

The current version, 2.0, is the first version to be in a public repository and also the first to have published articles describing it in detail. These publications are our [XXX Main Preprint Article](#prepr) and the [XXX Main Published Article](#publ).  

The current version uses a power law distributions of preferred degree. These distributions were parameterised by mathematical analysis performed by Pieter Libin, applying maximum likelihood methods ([Clauset et al. 2009](#clau)) to the behavioural data obtained in the 4 Cities Study ([Buvé et al. 2001](#buve); [Ferry et al. 2001](#ferry)). 

Prior to the current version, version 1.0 already used its main sexual network, HIV and other STIs capabilities, albeit not in the current form, and not being thoroughly described in the literature. Version 1.0 was studied by Diana Hendrickx and colleagues and its capabilities and epidemiological predictions regarding epidemics of HIV-1 and HSV-2 were compared to the simulator Simpact 1.0 ([Hendrickx et al. 2021](#hendr)).

## System requirements

StepSyn 2.0 requires [R version 4.1.0](#r410) or later and [RStudio version 2023.12.1](#rstud) or later to run. It can run from the console without RStudio too. In addition to the more general R packages, it requires the installation of the following ones: **graphics**, **grDevices**, **plot3D**. A normal personal computer is enough to run the simulator, better if it has an i7 processor or later. StepSyn 2.0 has been extensively tested within Windows (with more testing done with Windows 10 Enterprise, but also with other Windows versions). It has not been tested in other operating systems, but in all likelihood it will run if they support R and RStudio.

## Installation

To install the simulator, you should first create a folder called "**Stepsyn**" in the root of your computer. You can use another folder name too, although that will need a small change in the code. Then, copy all the files that are in the **Stepsyn folder of the repository** to your folder. You can copy also the files that are in the root of the repository.  

You then enter RStudio, and can edit the source files of the simulator (files with the .R and .txt extensions). Make sure that your RStudio has the R packages listed in the previous section installed.

## Repository structure

The repository structure is very simple. It has a root folder with only the **documentation files**: [README.md](README.md), [CITATION.cff](CITATION.cff), [LICENSE.txt](LICENSE.txt), XXX. And it has a **Stepsyn** folder with all source files, tables and plot files. The source files are either files with the .R extension, which are **runnable files** and **files with functions**, files with the .txt extension, which are also R files containing **parameter definitions** and settings, and .pdf files with plots. The database file is **tab4cs_yaounde.txt**. The plot files are PDF files with the .pdf extension.

## Running the simulator

To run the simulator, you enter RStudio and open the file **stepsyn.R**. This is the main simulation file, the one that calls all the functions defined in the other R files. You run Stepsyn 2.0 by simply running this file.  

However, before running, you should first look into some control parameters. First, in the stepsyn.R file itself, see the first instruction. It is **stepsyn.working.directory <- "C:/Stepsyn"**. If you have installed the simulator in a folder with other name, replace the folder name in the instruction above.  

You then edit the file **par_control.txt**. This is the main control parameter file. The parameter **N.sims** defines the number of simulation runs. For the first experiment, you can assign it to 1, so that it runs fast. The parameters **years.sim** and **weekly.steps** define how many time steps will be run. For example, setting them to 30 years and TRUE, respectively, means that each simulation run will have a 30 years and 52 weekly time steps per year, or 1560 weekly steps.  

After setting N.sims <- 1, and saving changes, you can run the stepsyn.R file. While running, it will display on the console the time step being run (by multiples of 20). It will take a few minutes. In the end, a message is displayed, acknowledging the end of all simulation runs (in this case, only 1).

You can then open the plot files generated. For example, **pl_PrevPopul.pdf** shows the population size over time, discriminated per population categories, the population structure (proportions of the population categories) and demographic rates of change over time. **pl_PrevHIVs.pdf** shows HIV prevalences and incidences over time per population category, for both HIV-1 and HIV-2.

## Input parameters

The input parameters are all defined and assigned to their default values in files with names **par_\*.txt**. You can change their assignments by editing the files in either RStudio or Notepad.  

StepSyn 2.0 is complex and depends on many parameters. Therefore I strongly recommend that you first work with the default values of all parameters, only gradually testing other values for them, prefereably one at a time.  

Many parameter files have comments explaining what are the algorithms used, and when their values are set based on a literature review, what are the literary sources supporting such choices. All the literary sources referred to can be found in the reference lists of both our [XXX Main Preprint Article](#prepr) and the [XXX Main Published Article](#publ).

### File par_control.txt

The most important parameter file is **par_control.txt**. There you can find the parameters **N.sims**, **years.sim** and **weekly.steps**, already referred to in the last section. 

The parameter **last.par.overrides.choices** permits to overwrite the values of potentially many parameter by loading extra parameter files with settings (for example, if this parameter is set to c(1,5), the program will load the extra files par_lastoverrides1.txt and par_lastoverrides5.txt). The parameter **std.parameters.choice** permits the same thing, for parameters specific of sexually transmitted diseases (STD). The advantage of these two parameters is that they permit to use large sets of values for many parameters, being each set project-specific, without the need to change the default parameter values. They are by default set to c(0) and 0, meaning that no extra parameter files are loaded. For example, the **Syphilis** parameters are defined in **par_syphilis.txt**, which assigns them to their default values. You can overwrite some of them in file **par_stdoverrides2.txt** and make sure this file is loaded by setting **std.parameters.choice <- 2** in par_control.txt. That way you keep Syphilis default parameters in par_syphilis.txt for reference.  

The parameter **interventions.choice** decides which set of interventions you will run. By default none. Interventions are an advanced feature, not described here.  

Next come a set of parameters toggling on or off the **simulation of each STD**, and the simulation of STD transmission, treatment of STDs and condom use. For example, **gonorrhoea.is.simulated <- T** (meaning TRUE) toggles on the simulation of Gonorrhoea and hence the loading of files **par_stdurc.txt** and **agenurcstd.R**. Next come a set of parameters deciding in which time step the STD will start. For example **gonorrhoea.year.starts <- 10** means that Gonorrhoea will start to be simulated on the start of year 10; for weekly time steps this means the first week of year 10, or week 469. In that week only, some individuals will be seeded with the Gonorrhoea, and the epidemic will start.  

The parameter **scenario** determines the demographics and a few other parameters of the scenario to be simulated. For example, scenario <- 8 means that the scenario is the city of **Yaoundé**, Cameroon, in 1997 and, accordingly, the parameter file **par_yaounde1997.txt** will be loaded with the relevant demographic parameters.  

The next three parameters define which **model of sexual network** will be run. **PROM_UNIFORM** will assign to all individuals the same preferred degree. This is the preferred number of short links in each 12 months. The probability of forming a link per week will be calculated accordingly and it will be the same for all individuals. **PROM_BTABLES** will assign preferred degree according to a distribution directly read from survey tables and **PROM_POWERLAW** will let preferred degree vary according to a power law distribution based on the same tables, as stated in the sections Overview and Scientific background.

### File par_callers.txt and external callers

Parameter file **par_callers.txt** is intended to control the possible call of the main simulation file (**stepsyn.R**) by an external caller file. The critical parameter is **call.stepsyn.r.from.file**. Set it to F (FALSE) to run stepsyn.R directly or set it to T (TRUE) if you want stepsyn.R to be called by an external caller file (for example, **acaller02.R**).  

External callers are very useful because they make the simulator run with specific sets of parameters, and with specific sets of features turned on, to perform potentially project-specific tasks. They can be also used to make several calls to stepsyn.R, each call with different values of one or more parameters, to compare the results. Currently, 9 pre-defined callers are available, **acaller01.R** to **acaller09.R**. In each of the callers you can see that the code calls the main simulation with the instruction **source("stepsyn.R")**, one or more times.  

For example, the caller **acaller01.R** calls the main simulation file 4 times, one per each combination of 2 values each of 2 parameters: fraction.circumcised and contacts.per.week.short. After running the simulations, acaller01.R stores the mean incidences of the 6 STDs simulated in a structure and then calls the file **aplotbox.R** to build boxplots showing how the incidences vary, by varying the above parameters.

Likewise, **acaller02.R** builds specialized plots that show the natural history of Syphilis and HSV-2, and **acaller03.R** builds specialized plots that show the properties of the sexual network. These plots were used in our publications (the [XXX Main Preprint Article](#prepr) and the [XXX Main Published Article](#publ)).  

### Other parameter files

The file **par_default.txt** defines parameters that control population changes, types of initialization, data storage, general statistics, special statistics, the plot outputs, special printouts to the console, internal checks, debug printouts and error processing.  

The file **par_behdefault.txt** defines parameters that control the sexual behaviour of individuals, namely how the pending male demand of short links is distributed by females, the distribution of durations of short links, divorce rates and other divorce management variables, visits of males to Commercial Sex Workers (CSW), frequency of sex acts per category, limitations on sex acts, anal intercourse among heterosexuals, transitions between single women, High Concurrency Women (HCW) and CSW, transitions between roles of Men Who Have Sex With Men (MSM), rates of change in behavioural variables, categories of CSW visit frequency and categories of condom use frequency.  

If the sexual network model is set to **PROM_BTABLES** (see par_control.txt), the behavioural table **tab4cs_yaounde.txt** and the related parameter file **par_behbtab4cs.txt** are loaded. If it is set to **PROM_POWERLAW**, the parameter file **par_behplaw.txt** with the parameters of the power laws is loaded. Normally, you will not need to change these parameters.  

The files **par_interventions\*.txt** load parameters that control the processing of interventions, using the **Interventions feature**. Each file defines one or more interventions, to be carried out during simulations. This is an advanced feature.  

The files **par_lastoverrides\*.txt** contain parameter settings that overwrite the settings done in the default parameter files. They are loaded after the latter, so that their settings overwrite the settings of the latter. You may want to use these files to define project-specific sets of parameter settings, potentially including many parameters. The advantage of this method is that you can keep the other parameter files little changed or unchanged, so that their default values remain for reference. The parameter files **par_stdoverrides\*.txt** perform the same function for STD-specific parameters. This is explained in the section about par_control.txt.  

The files **par_constants.txt** and **par_stdconstants.txt** define constants used throughout the program. You should not change these constants.  

The file **par_yaounde1997.txt** contains the definitions of the scenario of the city of Yaoundé in 1997. This includes population numbers per population category, rates of natality, mortality, immigration and emigration and male circumcision frequency. You can either change values here, or create other scenario files, and instruct their loading in par_control.txt.  

The file **par_stddefault.txt** defines parameters common to several STDs, including healthcare seeking behaviour by individuals, parameters of the Weibull distributions, seeding method, the separation of infectious tracts and proportions of people experiencing pain or distress per STD symptom.  

The files **par_std\*.txt** define STD-specific parameters, including natural history, durations of stages and substages, seeds, immunity to re-infection, transmission probabilities, healthcare seeking and healthcare outcomes. Among these, **par_stdhiv.txt** defines the parameters of both **HIV-1** and **HIV-2**, and potentially several HIV-1 strains. The parameters of Urethritis-causing (URC) STDs, such as **Gonorrhoea** and **Chlamydia** are defined in **par_stdurc.txt**. The files **par_stdsyphilis.txt**, **par_stdchancroid.txt** and **par_stdhsv2.txt** define the parameters of **Syphilis**, **Chancroid**, and **HSV-2**, respectively.

## Output

StepSyn 2.0 generates many different plots. Some are Some of them are **basic plots**, generated whenever a simulation is run. Others are **HIV monitoring plots**. Others are **special plots**. In addition, the simulator can print many data and statistics in the RStudio console.  

### Basic plots

Currently, basic plots consist of .PDF files, and they are (re)generated from plotting R files, themselves called by **stepsyn.R**. The plot files with names **pl_Prev\*.pdf** show how many variables change over the timespan of each simulation, disposed in 3 columns, for simulation runs 1, 2 and 3.  

Among these, **pl_PrevPopul.pdf** shows population numbers per population category, population structure and rates of population change, AIDS deaths, divorce and new short link formation. The file **pl_PrevLinks.pdf** displays short link dynamics per population categories, including mean and standard deviation of number of current links, mean number of sex acts per week, and mean duration of links.  

The plot file **pl_PrevGenUlcers.pdf** displays separately the prevalence of **genital ulcers** and the prevalence of **anal ulcers**, both per population category. It also shows the proportions of the several Genital Ulcer Diseases (GUD) in the etiology of genital ulcers.  

The other **pl_Prev\*.pdf** files show prevalences and incidences per population category for specific STDs.  

Other files show the properties of the sexual network. The file **pl_Degrees1.pdf** depicts regression plots of theoretical (mathematically-derived) preferred degree (preferred number of short links per year) versus simulated preferred degree. The file **pl_Degrees2.pdf** depicts regression plots of simulated preferred degree versus realised degree (number of current short links). The file **pl_Histogr3D.pdf** depicts 3-dimensional histograms of simulated preferred degree versus realised degree, with frequency in the z axis.  

The files **pl_HistogrNetwork1.pdf** and **pl_HistogrNetwork2.pdf** show histograms of preferred degree, current degree, per-time step probability of forming link and link duration.  

The file **pl_Box\*.pdf** display boxplots comparing incidences for all STDs between different **result sets**. A result set is a set of disk files storing the results of a single stepsyn.R call (with N.sims simulation runs). For example, you can decide to store 4 result sets. Run the first set of simulations, the second set with some critical parameters altered in relation to the first set, and so on. After running all the 4 sets, you can see the resulting incidences of the STDs compared in boxplots, each box representing a set. Each set is a set of simulations, potentially with different numbers of runs (N.sims). The file **pl_BoxSTDs.pdf** shows boxplots of mean incidences and the file **pl_BoxVars.pdf** shows boxplots of peak incidences.  

### HIV monitoring plots

HIV monitoring plots are plots built by the main **HIV Monitoring feature**. This feature aims to examine HIV infection characteristics in great detail. The feature can be turned on in **par_stdhiv.txt**. If it is turned on, several plots are built when stepsyn.R runs.  

The file **pl_HIVextra1str1.pdf** shows in a grid, for a set of monitored individuals infected by HIV-1, the courses of several variables over time: viral load, CD4 count, the timings of AIDS, death, diagnosis, Antiretroviral Therapy (ART) eligibility, ART start, ART drop-off and virologic failures. The file **pl_HIVextra1str2.pdf** shows the same for HIV-2.  

The file **pl_HIVextra2.pdf** shows several histograms, of initial (pre-infection) CD4 count, CD4 count, set point viral load and time, time of progression to AIDS and duration of AIDS, for both HIV-1 and HIV-2.  

The file **pl_HIVextra3.pdf** shows data on the relationship between viral load and rates of CD4 decline, and the fitting of such data by smooth spline curves made by the simulator.

### Special plots

Special plots are built by specialised and relatively flexible functions defined in aplfuncgen.R, aplfunchiv.R and aplfuncstd.R, in turn called by callers of the main simulation (acaller02.R, acaller03.R, etc). Currently, they are implemented as .TIFF files. They are created when the callers run and can be considered an advanced feature.

### Prints to the console

If you open **par_default.txt** and toggle some parameters to TRUE, when the simulator runs, it will print informations about running operations and partial results. For example, with **debug.links.set <- T** you toggle on the printing of informations about link formation.  

If you set **debug.plumb.stages.set <- T**, you activate the **Plumbs feature**. This feature prints to the console statistics about the stages of each STD. The feature, however, is only useful, if you know the meaning of the variables displayed. To know it, you should inspect the plumb function of each STD. For example, if you want to plumb the stages of HSV-2 in certain selected time steps, make debug.plumb.stages.set <- T. Then open the HSV-2 R file, ahsv2.R and go to the function **plumb.hsv2.stages()**. Inside that function you can see the statistics that are calculated by the Plumbs feature for HSV-2 and the meaning of the variables printed.

## Documentation

In the GitHub root folder of StepSyn 2.0 you can find the current file, [README.md](README.md), the transcript of the license, [LICENSE.txt](LICENSE.txt), and the citation in YAML format, [CITATION.cff](CITATION.cff).  

You can also find there the XXXXX **User_Guide.pdf** file.  

A detailed review of the parameters and algorithms, as well a discussion of the choices based for parameter values, including their support in existing literature, is in our [XXX Main Preprint Article](#prepr) and in our [XXX Main Published Article](#publ).  


## Citation

If you use this simulator in your research, please cite the software as follows:  

Sousa, João Dinis de (2026). *StepSyn 2.0: Simulator of Sexually Transmitted Infections with Epidemiological Synergies* (Version 2.0) [Computer software]. Zenodo. <https://doi.org/10.5281/zenodo.XXXXXXX>. Source code: <https://github.com/jdsousa/stepsyn20>.  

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

The license applying to the simulator is the General Public License 3.0 or later. A transcript is stored in the file [LICENSE.txt](LICENSE.txt).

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
  http://www.posit.co/. </a>  

