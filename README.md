## Sonic Mozart
![Mozart portrait](./img/Wolfgang-amadeus-mozart.png "Mozart portrait")

## Citation
Chen W. Zhu, Chris Hill, Rosie-May Kennedy, “Sonic Mozart: Coding Mozart’s Piano Sonata No. 16 in C Major (K545) in Sonic Pi with a Programmatic Approach” (Summer 2024) at https://github.com/icaruszhu/sonic-mozart

## Coding Mozart with Sonic Pi
Mozart composed Piano Sonata No. 16 in C major (K. 545) in 1788. The Sonata contains three movements: Allegro (4/4), Andante (3/4) and Rondo: Allegretto (2/4) The piece is sometimes nicknamed "Sonata facile" intended for beginners, but there can be technical chanllenges that go beyond basic skills by mere "begginers". For more information about this work, see https://en.wikipedia.org/wiki/Piano_Sonata_No._16_(Mozart) . A good "engraved" score (with LilyPond code ) can be found here: https://www.mutopiaproject.org/cgibin/piece-info.cgi?id=998

We manually coded the first movement of this work using Sonic Pi in the summer of 2024. It took us a few weeks to get this done. In order to keep the code neat, we have used `lambda` functions with variables indicating bar numbers, which, in our view, are a bit more human readable. More explanatory text can be found here. We've tried our best to have the coded notes correct, but there might still be errors. Pull requests are welcome if you spot any mistakes. 

![K545 First Movement](./img/k545-first-mvmt.png)
First 4 bars of Mozart’s Piano Sonata No. 16 with the Alberti bass.

## Buffer limit
As the main file contains more lines of code that Sonic Pi can handle, one needs to save the main code file locally on the disk. Use the `run_file "[path_to_the_file]"` command from a Sonic Pi buffer to run the main code. For example, if the main music file is in the same folder, one can do this (if on a Linux system).

```{sonic-pi}
run_file "./Mozart-K545-mvmt1-two-parts-with-section-markers.sp"

```


## Acknowledgement
For this Sonic Pi coding project, we are thankful to a grant from the College of Arts and Law (University of Birmingham)'s Collaborative Research Internship scheme to allow current students to learn new research skills with academics. 

