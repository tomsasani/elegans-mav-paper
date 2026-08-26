#let vlk = [Volkova _et al._ (2020)]
#let cel = [_C. elegans_]

#set text(
  font: "Libertinus Serif"
)

#show ref: set text(fill: blue)
#show link: set text(fill: blue)

#set page(numbering: "1")
    
#show heading.where(level: 1): set text(12pt)
#show heading.where(level: 2): set text(blue)

#show figure.caption: set align(left)
#show figure.caption: set text(11pt)

#align(center)[= Supplementary Figures]
\

#align(center)[Thomas A. Sasani and Aaron R. Quinlan]
#align(center)[Dept. of Human Genetics, University of Utah, Salt Lake City, UT]
#align(center)[corresponding authors: #link("tom.sasani\@utah.edu")[tom.sasani\@utah.edu], #link("aquinlan\@genetics.utah.edu")[aquinlan\@genetics.utah.edu]]
\

#set text(size: 11pt)


#set align(center)
#image("fig/Supp. Fig. 1.png", width: 80%, )
#set align(left)
#block([Supplementary Figure 1: *Sequencing depth across #vlk strains*. We used `mosdepth` @Pedersen2018-dc to calculate the average genome-wide sequencing depth in all strains treated with EMS, DMS, and MMS. Each point represents a single strain and is colored according to the Illumina platform (HiSeq 2000 or HiSeq X Ten) used for sequencing.])<fig-s1>

#pagebreak()


#set align(center)
#image("fig/Supp. Fig. 2.png", width: 80%, )
#set align(left)
#block([Supplementary Figure 2: *Empirical MAVs occur in higher-complexity sequences than spurious MAVs*. We used `mutyper` @DeWitt2020-xm to extract the flanking 10 nucleotides of sequence context surrounding every MAV with at least three reads of support (including $n$ = 139 "empirical" MAVs and $n$ = 325 "spurious" MAVs identified using a random strain's sequencing reads). We then calculated the Shannon entropy of the 20bp nucleotide context (excluding the mutated nucleotide) at each MAV. We also calculated the entropy of the 20bp nucleotide context surrounding all $n$ = 68,657 biallelic SNVs (excluding MAVs) observed in DMS, EMS, and MMS-treated strains.])<fig-s2>


// #set align(center)
// #image("fig/Supp. Fig. 3.png", width: 60%, )
// #set align(left)
// #block([Supplementary Figure 3: *Similar rates of multi-allelism using an orthogonal SNV callset.* Using a callset of N _de novo_ SNVs identified using DeepSomatic @Park2025-gs (as opposed to the existing SNV callset distributed alongside #vlk), we recreated all major analyses from the manuscript. As in @fig-4, we observe a higher fraction of multi-allelic SNVs than expected by chance using the DeepSomatic callset.])<fig-s3>

#pagebreak()

#set align(center)
#image("fig/Supp. Fig. 3.png", width: 100%, )
#set align(left)
#block([Supplementary Figure 3: *Schematic of lesion segregation during _C. elegans_ embryogenesis.* 
In each panel, we depict the fate of a single nucleotide on the paternally-inherited chromosome in an F1 embryo (the offspring of a mutagenized P0). 
These illustrations are simplified versions of the schematic shown in @fig-5.
We do not depict the maternally-inherited chromosome, which is assumed to be lesion-free.
Single-nucleotide sites are depicted as half-circles; the top half corresponds to the forward strand and the bottom half corresponds to the reverse strand.
Half-circles are outlined in red if that strand carries a lesion at that site.
Half-circles are colored grey if they possess a "reference" (non-mutated) nucleotide at the site, and either green or gold if they possess a non-reference nucleotide.
Circles are fully colored if a mutation is "fully-resolved" (i.e., double-stranded).
*a)* If a lesion-containing strand segregates into a somatic progenitor cell (or undergoes error-free repair) prior to the $P_4 #sym.arrow Z_2 / Z_3$ cell division, no gametes will possess a mutation.
*b)* If the lesion templates an incorrect nucleotide (colored in green) during the $P_3 #sym.arrow P_4$ division,  segregates unrepaired into gamete progenitors, and later templates the incorporation of a second incorrect nucleotide, the second _de novo_ mutation (colored in gold) will be present in a comparatively small fraction of mature gametes.
*c)* If the lesion templates an incorrect nucleotide during an early embryonic cell division, and the incorrect nucleotide continues to segregate into the gamete progenitors (i.e., the $P$ lineage), half of all mature haploid gametes will possess the mutation. ])<fig-s3>

#pagebreak()



#set align(center)
#image("fig/Supp. Fig. 4.png", width: 80%, )
#set align(left)
#block([Supplementary Figure 4: *EMS-derived mutations occur in more conserved regions of the genome.* We measured the phyloP @Pollard2010-dx score (using the `phyloP135way` track for the `ce11` reference assembly, downloaded from the UCSC Table Browser) at every SNV identified in strains treated with DMS, EMS, and MMS in #vlk. Here, we show the cumulative fraction of SNVs with a phyloP score of at least $x$. Two-sided Kolmogorov-Smirnov $p$-values from comparisons of phyloP score distributions between DMS and EMS: $2.3 times 10^(-13)$; between DMS and MMS: $0.3$; between MMS and EMS: $1.9 times 10^(-28)$. ])<fig-s4>