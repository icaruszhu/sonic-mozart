![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.19511288.svg "https://doi.org/10.5281/zenodo.19511288")

## Sonic Mozart
![Mozart portrait](./img/Wolfgang-amadeus-mozart.png "Mozart portrait")

## Citation
- Chen W. Zhu, Chris Hill, Rosie-May Kennedy, “Sonic Mozart: Coding Mozart’s Piano Sonata No. 16 in C Major (K545) in Sonic Pi with a Programmatic Approach” (Summer 2024) at <https://doi.org/10.5281/zenodo.19511288> 
  + GitHub repo: https://github.com/icaruszhu/sonic-mozart

## Coding Mozart with Sonic Pi
Mozart composed Piano Sonata No. 16 in C major (K. 545) in 1788. The Sonata contains three movements: Allegro (4/4), Andante (3/4) and Rondo: Allegretto (2/4). While sometimes nicknamed 'Sonata facile' to imply the sonata is intended for beginners, the work presents technical challenges that can extend beyond the proficiency of a mere typical beginner. For more information about this work, see https://en.wikipedia.org/wiki/Piano_Sonata_No._16_(Mozart) . A good "engraved" score (with LilyPond code ) can be found here: https://www.mutopiaproject.org/cgibin/piece-info.cgi?id=998

We manually coded the first movement of this work using Sonic Pi in the summer of 2024. It took us a few weeks to get this done. In order to keep the code neat, we have used `lambda` functions with variables indicating bar numbers, which, in our view, are a bit more human readable. More explanatory text about the coding practice and our reflection can be found here:

- Chen W. Zhu, Christopher Hill and Rosie-May Kennedy, ‘Investigating Sonic Pi as Music Encoding’ (17 July 2024) at <https://cwzhu.gitlab.io/pages/CRI-Sonic-Pi-2024.html>

We've tried our best to have the coded these many notes in the most sensible way, but there might still be errors. It is worth noting there can be multiple ways of encoding a music work like this, and we have only provided one version among many possibilities. Pull requests are welcome if you spot any mistakes. 

![K545 First Movement](./img/k545-first-mvmt.png)
First 4 bars of Mozart’s Piano Sonata No. 16 with the Alberti bass.

## Buffer limit
As the main file contains more lines of code that Sonic Pi can handle, one needs to save the main code file locally on the disk. (You will not get any sound by evaluating the entire code from the  main file in Sonic Pi, and there will be no error messages.) Instead, use the `run_file "[path_to_the_file]"` command from another Sonic Pi buffer to run the main code. For example, if the main music file is in the same folder, one can do this (if on a Linux system).

```{sonic-pi}
run_file "./Mozart-K545-mvmt1-two-parts-with-section-markers.sp"

```

## Acknowledgement
For this Sonic Pi coding project, we are thankful to a generous grant from the College of Arts and Law (University of Birmingham)'s Collaborative Research Internship scheme to allow current students to learn new research skills with academics. 
