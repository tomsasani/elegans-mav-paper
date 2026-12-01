// #import "@preview/stellar-springer-nature:0.1.0": article, bmhead

#import "@preview/retrofit:0.2.0": backrefs

/*
  Default formatting wraps pages in parentheses and makes them bold.
  Change the formatting with `backrefs.with(format: l => ...)` to your liking.

  When reading in a relative path to a bibliography file, a special
  `read` function has to be provided, see the manual for details.
*/
#show: backrefs.with(
  format: links => text(gray)[(Cited on p. #links.join(", ", last: " and "))],
  read: path => read(path),
)

#set par.line(numbering: "1")

#let vlk = [Volkova _et al._ (2020)]
#let cel = [_C. elegans_]

#set text(
  font: "Libertinus Serif", size: 12pt
)

#show ref: set text(fill: blue)
#show link: set text(fill: blue)

#set page(numbering: "1")
    
#show heading.where(level: 1): set text(13pt)
#show heading.where(level: 2): set text(blue)

#show figure.caption: set align(left)
#show figure.caption: set text(11pt)


#align(center)[= Inherited DNA damage generates multi-allelic mutations in _C. elegans_]
\

#align(center)[Thomas A. Sasani and Aaron R. Quinlan]
#align(center)[Dept. of Human Genetics, University of Utah, Salt Lake City, UT]
#align(center)[corresponding authors: #link("tom.sasani\@utah.edu")[tom.sasani\@utah.edu], #link("aquinlan\@genetics.utah.edu")[aquinlan\@genetics.utah.edu]]
\

== Abstract

Exogenous and endogenous mutagens generate a wide variety of DNA lesions, including bulky adducts, chemical modifications, and single- or double-stranded breaks. 
A phenomenon called "lesion segregation," in which lesions evade repair and persist for multiple cell divisions, has recently been documented in tumors and healthy somatic tissues from mice and humans, respectively. 
Persistent lesions can generate multi-allelic variants (MAVs) by serving as templates for multiple rounds of error-prone replication.
By reanalyzing data from a large #cel mutagenesis experiment, we observed robust evidence for MAVs at a small fraction (\~0.2%) of mutated sites in the offspring of strains treated with alkylating agents. 
Because these sequencing data were derived from the progeny of a single F1 animal — itself the offspring of a mutagenized P0 — all mutations should be biallelic. 
The presence of multi-allelic variation implies that some DNA lesions are transmitted to the F1 zygote, evade repair, and are repeatedly bypassed by error-prone polymerases during embryogenesis. 
We suspect that many more lesions are inherited than is suggested by MAV prevalence, and that a large fraction of biallelic mutations are also caused by inherited lesions.
Our results demonstrate that DNA lesions serve as durable, transgenerational templates for mutagenesis in #cel. 
We speculate that lesion segregation in the early embryo may be a source of mosaicism and genetic diversity in humans, as well.

== Introduction

Myriad sources of damage leave behind lesions on DNA molecules.
While many lesions are efficiently repaired, others survive long enough to be encountered by DNA polymerases during cell division.
These high-fidelity polymerases are often unable to replicate across lesions, triggering the recruitment of specialized translesion synthesis (TLS) polymerases @Sale2013-gj @Minocha2026-bv @Waters2009-wc.
Owing to their unique structural features, including large, accommodating active sites and a lack of exonuclease proofreading abilities, TLS polymerases are capable of synthesizing over DNA adducts, abasic sites, and other lesions that might normally lead to polymerase stalling and replication fork collapse @Gyure2023-ni @Kusumoto2002-re @Haracska2000-ac @Fischhaber2002-rz @Prakash2005-od.
However, the permissive nature of translesion synthesis comes at a cost.
While many TLS polymerases are highly specialized and replicate across their cognate lesions with relatively high fidelity, TLS is more error-prone than synthesis across undamaged DNA @Minocha2026-bv @Matsuda2001-ud @Vaisman2017-jw @Waters2009-wc.
TLS polymerases can also introduce new mutations downstream of lesions in a process called "collateral mutagenesis" @Poti2022-ms @Spisak2025-pk @Anderson2024-fl.

=== Lesion segregation and multi-allelic mutations

Aitken _et al._ (2020) @Aitken2020-fy previously documented a phenomenon called "lesion segregation," in which DNA lesions persist unrepaired for at least one cell division following a mutagenic insult. 
As long as a lesion evades DNA repair machinery, it can serve as a template for replicative enzymes, including error-prone translesion synthesis polymerases.
In one round of DNA replication, an incorrect base might be incorporated opposite a lesion; in a subsequent round of replication, another incorrect base might be incorporated (@fig-1).
Persistent lesions therefore become "engines of genetic diversity" by generating multi-allelic mutations @Aitken2020-fy @Anderson2024-fl.
Remarkably, some lesions can persist for years in human blood, liver and bronchial tissue @Spencer-Chapman2025-er.

#figure(
  image("fig/Figure 1.png", width: 80%), caption: [*Persistent lesions can create multi-allelic mutations.* DNA lesions (shown as red triangles) occur after exposure to an exogenous or endogenous mutagen. If lesions are not removed or repaired prior to DNA replication, error-prone translesion synthesis (TLS) polymerases might incorporate an incorrect base opposite the lesion, creating a lesion-mutation duplex. Lesion-mutation duplexes resolve into double-stranded mutations following a subsequent round of DNA replication. If a lesion continues to evade DNA repair machinery, it may eventually serve as a template for the incorporation of a different incorrect base (shown as a green circle). Figure adapted from @Anderson2024-fl and @Aitken2020-fy.], 
) <fig-1>

=== A large-scale mutagenesis experiment in #cel
Previously, Volkova _et al._ @Volkova2020-gt mutagenized 54 _Caenorhabditis elegans_ strains with 12 DNA damaging agents. 
Most of these strains harbored homozygous loss-of-function alleles in genes related to DNA replication and repair, including translesion synthesis (e.g., _polk-1_) and nucleotide excision repair (e.g., _xpc-1_).  

Here, we reanalyze sequencing data from these mutagenesis experiments and find compelling evidence for multi-allelic variants (MAVs) in the offspring of many strains.
We are confident that these MAVs are not due to sequencing errors or alignment artifacts.
Instead, we believe that MAVs arise when a lesion occurs in a parental (P0) gamete, is transmitted to an F1 zygote, and persists  long enough during embryogenesis to serve as a template for the incorporation of multiple _de novo_ alleles. 
Given the invariant developmental lineage of #cel @Sulston1977-gh @Sulston1983-zz, we estimate that an inherited lesion must persist for at least five embryonic F1 cell divisions in order to generate multi-allelism in the gametes of that F1.
However, lesions need only segregate unrepaired for a single cell division to generate biallelic _de novo_ mutations in the F1 germline.
We also observed nearby pairs of "incompletely linked" biallelic SNVs, suggesting that lesions undergo error-free synthesis and create collateral downstream mutations.
Certain mutagens appear to cause greater levels of multi-allelism than others, though the stochastic nature of post-zygotic lesion segregation and the spectra of lesion-induced mutations make it difficult to confidently interpret these differences.
Nevertheless, our results suggest that DNA damage can persist from generation to generation in #cel. 
These persistent lesions become potent engines of mutagenesis, influencing the genetic diversity of future generations long after they arise.


== Results

=== Re-analyzing a #cel mutagenesis experiment

In #vlk, 54 strains of _Caenorhabditis elegans_ nematodes were either a) maintained for between 5 and 40 generations in mutation accumulation (M.A.) experiments or b) treated with various concentrations of  DNA damaging agents.

#block(
  fill: luma(230),
  inset: 8pt,
  radius: 4pt,
  [*#underline[Box 1]: Mutagenesis strategy in #vlk*.
P0 hermaphrodites were treated with twelve genotoxins, including alkylating agents, gamma radiation, and UV-B.
In most experiments, L4 or young adult (YA) worms were treated with the genotoxin of interest, allowed to recover for 24 hours, and transferred to fresh plates.
After 6 hours of egg-laying, P0 adults were removed.
Two F1 animals at the L4 stage (the offspring of the mutagenized P0s) were transferred to individual plates and allowed to proliferate. 
A single one of these F1 lines was then expanded and used for DNA extraction and sequencing.
Typically, three replicate lines were created for each genotoxin/genotype experiment.]
) <box-1>

Inspired by recent work @Aitken2020-fy @Anderson2024-fl @Spencer-Chapman2025-er, we hypothesized that a potent burst of genotoxins could create DNA lesions that persist for multiple cell divisions in #cel.
Because a single F1 – the “child” of a mutagenized P0 – was used to initiate the population of worms used for sequencing (see #link(<box-1>, "Box 1")), we should only observe mutations derived from lesions that were present in a single P0 sperm or egg cell (or the progenitors of those cells).
As it’s succinctly described in #vlk:

#set quote(block: true)
#quote()[
"_The zygotes which lead to the F1 generation provide a single cell bottleneck where mutations of exposed male and female germ cells are fixed before being clonally amplified during #cel development and passed on to the next generation in a Mendelian ratio._"]

After genotoxin treatment and sequencing, #vlk performed read alignment and called single-nucleotide, insertion/deletion (indel), and structural variants (SVs).
In total, the authors identified 135,348 high-confidence _de novo_ single-nucleotide variants (SNVs) in 2,717 strains treated with genotoxins or maintained in M.A. experiments (@fig-2).
Here, we limit our analyses to the subset of SNVs observed in strains treated with three alkylating agents: dimethyl sulfate (DMS), ethyl methanesulfonate (EMS), and methyl methanesulfonate (MMS).
We chose these genotoxins for three reasons: first, because they primarily generated single-nucleotide and multi-nucleotide (as opposed to indel or SV) mutations; second, because they were among the most potent mutagens used in the study; and third, because worms treated with these three genotoxins were mutagenized at the same life stage (young adult; YA). 
We further filtered the SNVs in DMS, EMS, and MMS-treated strains to remove variants in annotated low-complexity sequences (*Materials and Methods*), producing a final callset of 68,796 alkylation-induced SNVs (@fig-2).
We expect these SNVs to be biallelic, as each sequenced population of worms was derived from a single F1 animal.

=== 


#figure(
  image("fig/Figure 2.png", width: 95%), caption: [*Number of genotoxin-treated strains and aggregate mutation counts in #vlk*. *a)* Simplified schematic of mutagenesis strategy in #vlk. P0 worms were treated with the desired dose of genotoxin and allowed to recover for 24 hours. After 6 hours of egg-laying, adult P0s were removed. Two F1s were singled onto individual plates and allowed to proliferate. The expanded progeny of a single F1 line were used for DNA extraction and sequencing. *b)* Number of strains corresponding to each mutagenesis or mutation accumulation (M.A.) approach. DMS: dimethyl sulfate, EMS: ethyl methanesulfonate, HU: hydroxyurea, MMS: methyl methanesulfonate. *c)* Number of SNVs attributed to each mutagen, aggregated across all mutagenized strains. Darker bars (outlined in black) indicate numbers of filtered SNVs, while lighter bars indicate the total number of SNVs before stringent filtering (see *Materials and Methods*). Numbers to the right of each bar indicate the number of filtered SNVs used in this study (unfiltered counts are shown in parentheses). In this study, we exclusively analyzed mutations caused by the alkylating agents DMS, EMS, and MMS.]
) <fig-2>


=== Multi-allelism at mutated sites

By inspecting aligned sequencing reads at mutated sites in the genotoxin-treated lines, we observed  evidence for numerous multi-allelic variants (MAVs) (@fig-3).
We found almost a thousand ostensibly biallelic SNVs with at least one read supporting a "third allele," though the number of candidate MAVs declined substantially if we required additional reads as evidence (@fig-3).
To obtain a high-confidence MAV callset, we required MAVs to be supported by at least 3 sequencing reads, leaving  139 MAVs out of 68,796 total SNVs (\~0.2%).

The #vlk strains were sequenced with two different Illumina platforms (HiSeq 2000 and HiSeq X Ten).
Nearly all of the strains processed on the HiSeq X Ten were sequenced to an average of \~30X depth, while those processed on HiSeq 2000 were sequenced to an average of \~90X (#link(<fig-s1>)[Supplementary Figure 1]).
To determine whether sequencing coverage significantly affected our ability to detect MAVs, we randomly downsampled every strain to an average of \~30X (*Materials and Methods*).
We detected 91 MAVs using the downsampled alignments, demonstrating that MAV detection requires relatively high sequencing depth, and suggesting the true number of MAVs in the #vlk strains is likely greater than our estimate here.

// Even after downsampling every strain to a uniform depth, it was challenging to determine whether we were more likely to detect MAVs in strains sequenced on a particular platform.
// Strains were not randomly assigned to be sequenced on HiSeq 2000 or HiSeq X Ten machines, and if the most "MAV-susceptible" strains (e.g., nucleotide excision repair mutants treated with high doses of mutagen) tended to be sequenced on a given platform, it would be difficult to disentangle the effects of sequencing platform from the effects of true biological variation on our observed counts of MAVs.
// Fortunately, for a small number of strains with multiple biological replicates, at least one replicate was sequenced on each platform.
// Using these replicate sequencing runs, 
// we observed 2 MAVs in  a significant effect of sequencing platform on observed counts of MAVs (permutation $p = 0.51$; *Materials and Methods*) 
// To truly estimate the effect of sequencing platform, we'd need to re-variant call everyone, since the SNVs themselves are derived from the original sequencing data.

#figure(
  image("fig/Figure 3.png", width: 100%), caption: [*Evidence for multi-allelism in the offspring of mutagenized #cel strains.* *a)* Diagram of aligned Illumina sequencing reads at a single-nucleotide variant observed in `CD0443a`, a line derived from an _xpf-1_ mutant strain treated with 0.4mM MMS, and an untreated control strain. Sequencing reads are sorted by start position and colored by read orientation (light grey: aligned to the forward strand, dark grey: aligned to the reverse strand). Bases aligned to the mutated reference nucleotide are colored. For simplicity of visualization, we show a maximum of 50 reads in each subplot. Legend shows the count of each allele aligned to the forward or reverse strand. *b)* Dotted vertical line shows the number of SNVs at which we observed >=3 reads supporting a third allele. In each of 100 trials, we calculated the number of SNVs at which we observed evidence for multi-allelism (>= 3 reads supporting a non-reference allele) using a random strain's sequencing reads. The distribution of "spurious" MAVs identified in each trial is shown as a grey histogram. *c)* We performed the random sampling procedure described in *b)* using varying thresholds on the number of reads required to support a candidate MAV. The blue line shows the number of empirical MAVs identified at each read threshold. The red line shows the enrichment of empirical vs. spurious MAVs identified at each threshold, calculated by dividing the total number of empirical MAVs by the average number of spurious MAVs identified across 100 random sampling trials.]
) <fig-3>

We were initially suspicious that MAVs were simply a result of sequencing errors or alignment artifacts.
In each DMS, EMS, or MMS-treated strain, we calculated the number of SNVs at which 3 or more reads supported a non-reference allele in a random strain (#link(<box-2>, "Box 2"), *Materials and Methods*).

#block(
  fill: luma(230),
  inset: 8pt,
  radius: 4pt,
  [*#underline[Box 2]: Generating a null expectation for the number of MAVs.*
To identify "empirical" multi-allelic variants (MAVs), we first searched for multi-allelic evidence at the set of $M$ SNVs (where $|M| = 68,796$) in 691 strains treated with DMS, EMS, or MMS. 
In a given strain, we asked whether there were 3+ sequencing reads supporting a 'third' allele at each of the strain's ostensibly biallelic SNVs $S; S in M$. 
If so, we classified the site as an MAV. 

We then calculated a null expectation for the number of MAVs we'd expect to see in a given strain due to sequencing error, alignment artifacts, and so on.
For a given strain with $S$ ostensibly biallelic SNVs, we randomly sampled a different strain's read alignments (from the complete collection of $n$ = 2,717 strains, excluding those with the same genotype as the focal strain, as some _de novo_ mutations may have fixed in a strain prior to genotoxin treatment).
We then used that random strain's alignments to calculate evidence for multi-allelism at each of the $S$ variants in the original strain.
Since a random strain should be homozygous for the reference allele at every variant observed in the focal strain, we considered any non-reference evidence to be evidence for a "spurious" MAV.
We repeated this process (randomly sampling a different strain's alignments and re-calculating evidence for spurious MAVs) 100 times.
// One disadvantage of this approach is that it does not completely account for differences in sequencing coverage across the strains.
// In a given trial, we might randomly sample a strain sequenced to 30X coverage, even if the original strain was sequenced to 80X. 
// However, by performing many random sampling trials, we believe that differences in sequencing depth can be safely ignored.

// We therefore explored an alternative approach to generate a null expectation for the number of MAVs. 
// In each strain, we randomly sampled $R$ from the mutation callset $M in.not S$, such that $|R| = |S|$.
// At each site in $R$, we then asked if there were 3+ sequencing reads supporting a non-reference allele. 
// This second approach was also imperfect and likely produces an inflated number of "spurious" MAVs.
// In a given strain with $S$ SNVs, we randomly sample $|S|$ mutations from the complete SNV callset; in strains with large $|S|$, we are guaranteed to randomly sample the same sites multiple times over the course of 100 trials.
// Moreover, the majority of mutations in the callset are derived from EMS; thus, "spurious" MAVs will be biased toward sequence contexts that are preferentially damaged by EMS.

// Both approaches (either randomly sampling alignments or randomly sampling SNVs) produced similar results, and we consistently observed far more MAVs than expected by chance.
]
) <box-2>

Compared to this null expectation, MAVs occurred far more often than expected by chance (@fig-3\b).
We observed an average of 3.3 spurious MAVs per random sampling trial, and never observed more than 18 spurious MAVs in a single trial. 
Even after removing SNVs in annotated low-complexity regions (*Materials and Methods*), we found that spurious MAVs occurred in sequences of lower complexity than "empirical" MAVs (two-sided Kolmogorov-Smirnov $p = 3.0 times 10^(-3)$; #link(<fig-s2>)[Supp. Fig. 2]).
There was no difference in sequence complexity between empirical MAVs and biallelic SNVs (two-sided KS $p = 0.29$; #link(<fig-s2>)[Supp. Fig. 2]).
Because many of the strains in #vlk were barcoded and sequenced in multiplexed Illumina runs, we also searched for evidence that "index hopping" (a phenomenon in which reads originating from one sample are incorrectly assigned to another sample during sequencing @Costello2013-kc) could explain the presence of MAVs (*Materials and Methods*).
We found no evidence that the "extra" alleles at MAVs were present in other strains, indicating that index hopping was unlikely to explain multi-allelism at SNVs.
Finally, we observed similar levels of strand bias at empirical MAVs and biallelic SNVs ($chi^2$ $p = 0.37$; *Materials and Methods*).

=== All tested alkylating agents create multi-allelism

Using our stringently filtered callset, we measured the degree to which different genotoxins generated multi-allelic variants.
Compared to the null expectation, MMS caused the greatest enrichment of MAVs in #cel (approximately 0.7% of all MMS-induced SNVs were multi-allelic) (@fig-4).
A substantial fraction of DMS-induced SNVs were multi-allelic, as well (\~0.5%).
Despite generating the largest number of SNVs overall, EMS generated relatively few MAVs (\~0.05%).
It is challenging to attribute these differences in MAV enrichment to the characteristics of specific mutagens, however (see *Discussion*). 

We provide a table of all observed MAVs observed in *Supplementary Table 1*, and have deposited interactive, self-contained Integrative Genomics Viewer HTML reports @Robinson2025-gg for each MAV on GitHub.
// To confirm that our results were not affected by the methods used to call _de novo_ SNVs in #vlk, we also performed the analyses described above with an SNV callset generated using DeepSomatic @Park2025-gs (*Materials and Methods*).
// Using these updated SNVs, we observed nearly-identical rates of multi-allelism — which were significantly higher than expected based on our random sampling approach — in strains treated with alkylating agents (#link(<fig-s3>)[Supp. Fig. 3]).
// All other trends, including sequence complexity surrounding empirical and spurious MAVs, strand bias, and so on, were also extremely similar in our analyses using DeepSomatic SNVs.

#figure(
  image("fig/Figure 4.png", width: 80%),
  caption: [*Enrichment of MAVs after treatment with three alkylating agents.*
  Using $n = 691$ strains treated with DMS, EMS, or MMS, we calculated the proportion of SNVs at which we observed 3 or more reads supporting a multi-allelic variant (MAV).
  The total number of empirical MAVs we identified in strains treated with a given mutagen is shown as a black "plus" sign.
  We then performed 100 random sampling trials to obtain a null expectation for the number of observed MAVs (see #link(<box-2>, "Box 2")).
  In each trial, we calculated the proportion of spurious MAVs identified across strains treated with the specified mutagen.
  The distribution of these spurious MAV proportions across 100 trials is shown using a colored jitterplot.
  
]
) <fig-4>


=== A simple model of transgenerational DNA damage

Convinced that the observed multi-allelic mutations were real sequence variants, we next considered how they might occur (@fig-5).
Let's first assume that genotoxin treatment occurs at the young adult stage (YA) in a P0 animal.

#let wrong_c = [#highlight(radius: 2pt, top-edge: 8pt, extent: 1pt, fill: yellow)[#text(fill: black)[*`C`*]]]
#let wrong_g = [#highlight(radius: 2pt, top-edge: 8pt, extent: 1pt, fill: green)[#text(fill: black)[*`G`*]]]

#figure(
  image("fig/Figure 5.png", width:90%), caption: 
  [*Lesions must segregate unrepaired into the $Z_2$ or $Z_3$ cell to generate multi-allelism.*
  In this toy diagram, we track the fate of a single lesion-containing DNA strand during the first few cell divisions of #cel embryogenesis.
  *a)* Following genotoxin treatment in a young adult (YA) worm, a lesion (shown as a red triangle) is generated in a haploid gamete.
  Here, a lesion is created at an adenine on the reverse strand of a haploid sperm cell's genome.
  A damage-free egg cell is then fertilized by the sperm cell that harbors a DNA lesion.
  *b)* The sperm-derived lesion could persist during the first few F1 embryonic cell divisions.
  If it evades repair, the lesion will segregate into either the $A B$ or $P_1$ cell (the two products of the first embryonic cell division).
  If the lesion-containing strand continues to segregate into germline progenitor cells ($P_2$, $P_3$, and $P_4$) without being repaired, it could template the incorporation of multiple unique derived alleles during gametogenesis.
  Here, the lesion templates the incorporation of a #wrong_c allele during the $P_3$ #sym.arrow $P_4$ division, and a #wrong_g allele during the $P_4$ #sym.arrow $Z_2 / Z_3$ division.
  // Critically, if the lesion-containing strand segregates into the $A B$ cell (or any of the non $P$-lineage cells), it could generate multi-allelism in the soma, but _not_ in the germline.
  If the lesion templates the incorporation of an incorrect base but either a) segregates into the somatic lineage or b) undergoes error-free repair prior to the $P_4$ #sym.arrow $Z_2 / Z_3$ cell division, the F1's gametes could be mosaic for two alleles, and the mutation would appear biallelic in future generations (see inset).
  In this toy example, we only depict the fate of the chromosome donated by the parental sperm cell.
  Recall that each cell also possesses a copy of the maternal chromosome — with a T:A base pair at the focal site — that contributes to the eventual population of F1 gametes.
]
)<fig-5>



Let's next imagine that in the mutagenized P0, a mature, haploid sperm cell harbors a DNA lesion (@fig-5).
After that sperm cell fertilizes an egg, what are the chances its lesion would persist long enough to create multi-allelism in the F1's gametes?
To answer this question, we can take advantage of the fact that the #cel embryonic lineage is essentially invariant @Sulston1977-gh @Sulston1983-zz.
All #cel gametes are derived from a single germline progenitor cell called $P_4$.
The $P_4$ cell divides to create $Z_2$ and $Z_3$, which localize to the gonad and give rise to all eventual sperm and oocytes @Hubbard2005-ky.
If the lesion segregates into the somatic lineage or undergoes error-free repair prior to the $P_4 #sym.arrow Z_2 / Z_3$ cell division — and never templates the incorporation of an incorrect base — the F1 gametes will only possess a single allele at that site, and any evidence of an inherited lesion will be lost (#link(<fig-s3>)[Supp. Fig. 3a]).
But what happens if an incorrect base _is_ incorporated opposite the lesion?

For example, let's consider the simplest possible way for an inherited lesion to generate multi-allelism in the next generation.
First, imagine that the lesion undergoes error-prone translesion synthesis (TLS) and a #wrong_c is incorporated opposite the lesion during the $P_3 #sym.arrow P_4$ division.
If the lesion is again bypassed by error-prone TLS during the $P_4 #sym.arrow Z_2 / Z_3$ division, both the first and second incorrect bases ( #wrong_c and #wrong_g ) will be present in mature gametes.
For the sake of example, we assume that error-prone TLS is the mechanism by which mutations are introduced opposite lesions.
One could also imagine other ways for _de novo_ mutations to occur, though these processes might result in the lesion being removed. 
For example, during the $P_4$ #sym.arrow $Z_2 / Z_3$ division, nucleotide excision repair machinery might remove the lesion and fill the gap with an incorrect nucleotide.
Though the lesion would disappear, both _de novo_ alleles would propogate into mature gametes.

It's also possible for an inherited lesion to generate mutations that appear _biallelic_ in subsequent generations.
For example, if a lesion templates a #wrong_c during the $P_3 #sym.arrow P_4$ division, but is repaired prior to $P_4 #sym.arrow Z_2 / Z_3$, only the *`T`* and #wrong_c will exist in the F1's mature gametes.
Similarly, if a persistent lesion templates two or more mis-pairing events, but those events generate the same exact mutation type, the next generation will only segregate for two alleles.
We believe that this simple model, in which a lesion-containing strand persists for multiple embryonic cell divisions, explains the presence of MAVs in the #vlk dataset.

=== Multi-allelic variants co-occur on the same chromosomes

Under our proposed model of embryonic lesion segregation, inherited DNA lesions segregate together — that is, on the same chromosome — into daughter cells during F1 embryogenesis.
As discussed in a recent analysis of multi-allelism in human cancers (Seplyarskiy), we would therefore predict that MAVs should frequently co-occur on the same chromosome.
Indeed, among the 23 #cel lines with more than 1 MAV, we observed 17 pairs of intra-line MAVs that occurred on the same chromosome (Supp. Fig. X).
To derive a null expectation for MAV co-occurrence, we randomly assigned $N$ SNVs in each of these 23 strains (where $N$ is the number of "empirical" MAVs in the strain) to be MAVs.
Across 1,000 trials, an average of 8.5 randomly-assigned MAVs co-occurred on the same chromosome (empirical $p = 3 times 10^(-3)$; Supp. Fig. X).

=== Evidence for collateral mutagenesis at alkylation lesions

In addition to multi-allelic variants, we observed unexpected allele combinations at pairs of nearby biallelic _de novo_ SNVs (@fig-6).

#figure(
  image("fig/Figure 6.png", width:90%), caption: 
  [*Evidence for collateral mutagenesis.*
  *a)* Diagram of aligned Illumina sequencing reads at a pair of nearby biallelic single-nucleotide variants in `CD0200d`, a line derived from an _xpf-1_ mutant strain treated with 0.4mM MMS. 
  Sequencing reads are sorted by start position and colored by read orientation (light grey: aligned to the forward strand, dark grey: aligned to the reverse strand). 
  Reads that support the _de novo_ allele at either site are colored (blue: supporting the _de novo_ allele at the "focal" site, gold: supporting the _de novo_ allele at the second site). 
  The "focal" site is arbitrarily defined as the first mutation in the pair with respect to the reference coordinates.
  Legend shows the count of each allele combination in reads aligned to the forward or reverse strand.
  *b)* A proposed model of error-free synthesis that could produce the read evidence shown in *a)*.
  Since the two _de novo_ alleles are never observed on the same DNA molecule, we assume they occurred via error-prone lesion bypass on separate chromosomes.
  If both lesions persist during F1 embryogenesis, they could undergo error-free synthesis, producing daughter chromosomes with neither _de novo_ allele.
  *c)* Same as *a)*, but showing evidence for two _de novo_ alleles on the same DNA molecule (blue: blue: supporting the _de novo_ allele at the "focal" site, green: supporting the _de novo_ allele at the second site).
  *d)* A proposed model of collateral mutagenesis that could produce the read evidence shown in *c)*.
  If a lesion templates both a _de novo_ allele opposite the lesion itself, and a _de novo_ allele at a downstream nucleotide, the second, downstream "collateral" allele will be linked to the first.
  Assuming collateral mutagenesis is less frequent than error-prone bypass at the focal lesion itself, the collateral mutations will likely be present at lower variant allele frequency (VAF) than the focal mutations.
  
]
)<fig-6>


Inspired by observations of "combinatorial" genetic diversity in Aitken _et al._ (2020) @Aitken2020-fy, we first searched for nearby pairs (<= 1,000 bp) of biallelic SNVs within each DMS, EMS, or MMS-treated strain.
At each pair ($n = 636$ pairs), we extracted sequencing reads that spanned both SNVs and searched for allele combinations that were inconsistent with the haplotypes we'd expect  in the progeny of a single diploid F1 animal.
// For example, at 12 pairs of nearby SNVs, we found evidence for reads that either 1) support the _de novo_ allele at the first site, 2) support the _de novo_ allele at the second site, or 3) support neither _de novo_ allele (@fig-6\a).
// Since they never appear on the same DNA molecule, the two nearby _de novo_ alleles almost certainly occurred on separate chromosomes (i.e., derived from independent lesions in the P0 sperm and egg).
// We therefore refer to these 12 pairs of SNVs as "unlinked."
// The presence of reads with neither allele suggests that one or both parental lesions were bypassed during F1 embryogenesis without introducing an error (@fig-6\b).
// If error-free synthesis were equally likely at both lesions, we'd also expect the variant allele frequencies either allele to be, on average, less than 50%.
// Overall, the distribution of VAFs of mutations in "unlinked" pairs is significantly lower than the distribution for biallelic, unclustered SNVs.

At $n = 11$ pairs of nearby SNVs, we observed reads that unexpectedly supported three unique haplotypes (@fig-6\a).
Because we always observed the two _de novo_ alleles on the same read, we assume that they originally occurred on the same chromosome.
The allele combinations depicted in @fig-6\a could reflect a mixture of mutagenic and non-mutagenic bypass over two independent lesions.
For example, if lesion bypass was always mutagenic at the upstream lesion, while the downstream lesion occasionally underwent error-prone synthesis, we might observe reads with only one of the two _de novo_ alleles.
However, two features of these paired SNVs suggest that collateral mutagenesis — a phenomenon in which error-prone translesion synthesis (TLS) polymerases extend past a lesion — is the more likely culprit.

First, if these SNV clusters were caused by two independent lesions on the same chromosome, we'd expect error-free synthesis to be equally likely at both lesions.
Thus, we should observe four possible haplotypes spanning each pair (`1-1`, `0-0`, `1-0`, and `0-1`, if `1` represents the _de novo_ allele and `0` represents the reference allele).
Instead, we always observed reads that uniquely supported one (but not both) of the two _de novo_ alleles.
Second, if the allele combinations in @fig-6 were caused by error-free synthesis at one or both lesions, we'd expect the mutation spectra of both mutations to be similar. 
To test this hypothesis, we assigned the allele with the highest VAF in each pair to be the "focal" allele, and the lower-frequency allele to be "secondary."
We observed a significant difference in mutation spectrum between "focal" and "secondary" mutations at these sites ($chi^2$ contingency $p = 0$; Supp. Fig. X). 
For EMS in particular — and in agreement with previous analyses of collateral mutagenesis (@Anderson2024-fl @Spisak2025-pk) — we find that the spectrum of "secondary" mutations is more diffuse than the spectrum of "focal" mutations, which is relatively narrow and more closely matches the expected EMS-derived spectrum.
This observation suggests that "focal" mutation spectra reflect error-prone lesion bypass, while "secondary" mutation spectra reflect the error profiles of translesion synthesis polymerases at downstream nucleotides.


== Discussion

In this analysis, we provide evidence that genotoxin treatment creates DNA lesions that persist from generation to generation in #cel nematodes.
In line with recent results @Wang2023-lg, we find that DNA damage in a P0 animal can produce a measurable transgenerational phenotype (here, the presence of multi-allelic variation in the progeny of an F1).
// While we've long known that parental DNA damage is repaired by the early embryo @Generoso1979-oa
Our work suggests that inherited lesions serve as durable, persistent templates for _de novo_ mutagenesis in #cel.

=== Prior evidence for the transgenerational effects of DNA damage in #cel

Wang et al. @Wang2023-lg recently demonstrated that paternal exposure to ionizing radiation leads to transgenerational embryonic lethality in #cel.
In their study, irradiated male worms were mated to healthy, "feminized" hermaphrodites.
While the F1 offspring of these irradiated males were mostly viable, a large proportion of F2s exhibited embryonic lethality.
The authors concluded that DNA damage — primarily in the form of double-stranded breaks (DSBs) — was transmitted from P0 sperm cells to the zygotes of the F1 generation.
// The authors speculated that mature _C. elegans_ sperm, which have a highly-compacted chromatin structure, are inaccessible to DNA repair machinery @Marchetti2007-rh.
// Only after those sperm have fertilized a zygote can their damaged DNA be repaired.
In the F1 germline, these damaged chromosomes triggered the formation of heterochromatin, preventing error-free mechanisms (like homologous recombination) from repairing DSBs and leading to embryonic lethality in F2s @Wang2023-lg. 
These results demonstrated that radiation-induced DNA damage persists from parental gametes to zygotes, and that inherited DNA damage can cause epigenetic changes that significantly impact the viability of future generations.
Here, we describe a related — but distinct — phenomenon, in which single-nucleotide DNA lesions are themselves inherited from generation to generation, serving as recurrent templates for _de novo_ mutations and generating heritable genetic diversity.

=== How likely is gametic mosaicism due to inherited lesions?

The probability that a DNA lesion occurs on both strands at the same nucleotide in a P0 gamete (or, that it occurs at the same nucleotide in both gametes) is extremely small.
Thus, we can safely assume that a given MAV is caused by the presence of a single lesion on a single DNA strand in a zygote.
We can also estimate the probability that a lesion-containing strand would segregate into a $P_4$ cell.
Assuming the lesion evades DNA repair machinery during each cell cycle, there is a 50% chance the lesion-containing strand will be inherited from a zygote to the $P_1$ cell, a 50% chance it will be inherited from $P_1$ to $P_2$, and so on (@fig-5).
Thus, the probability that a lesion is inherited by the $P_4$ cell (assuming it is not repaired) is simply $0.5^4 = 0.0625$.
Lesion segregation in the early zygote is therefore stochastic, depending on the vagaries of Mendelian segregation.

=== "Second-hit" germline mutations are unlikely to explain multi-allelism

We also considered the possibility that MAVs might occur via "second hit" mutations at previously mutated sites.
When discussing this possibility, we will refer to two different kinds of mutations that could occur in a mutagenized worm (or in its progeny): lesion-_dependent_ mutations, which arise via error-prone bypass of DNA lesions, and lesion-_independent_ mutations, which are a consequence of the "background" germline _de novo_ mutation rate in a given strain and occur at an approximately uniform rate across the genome, regardless of whether a lesion is present. 
Overall, we believe that lesion-_independent_ second-hit mutations are very unlikely to explain the preponderance of MAVs in the #vlk dataset for two reasons: 1) lesion-independent germline mutation rates are very low, and 2) even if they do occur, lesion-independent second-hits are unlikely to be detectable in the sequencing data derived from an F1's progeny.

We begin by addressing the first of these two explanations.
In wild-type worms, the germline single-nucleotide mutation rate ($mu_("SNV")$) is estimated to be approximately $2.9 times 10^(-9)$ per haploid base pair, per generation (\@saxena). 
If an F1 produces $N = 300$ F2 progeny (roughly the maximum fecundity of a single hermaphrodite worm), and that F1 already carries $M = 1,000$ heterozygous mutations (roughly the maximum number of _de novo_ alleles we observed in the offspring of any mutagenized strain), we can calculate the naive probability that at least one lesion-independent second-hit would occur among the $2N$ haploid gametes produced by the F1: $P(gt.eq "1 second hit") = 1 - (1 - mu_("SNV"))^(2N\M) = 1.7 times 10^(-3)$. 
Since we identified a median of 71 _de novo_ SNVs in DMS, EMS, and MMS-treated strains, $P(gt.eq "1 second hit")$ likely  represents an upper bound.
// Of course, lesion-independent second-hits might occur during F1 embryogenesis or early gametogenesis (like the lesion-_dependent_ second-hit depicted in @fig-5) and manifest as mosaic in multiple F2s.
// Since $mu_("SNV")$ represents the total mutation rate across the \~15 cell divisions that separate a fertilized zygote from a mature gamete, the probability of an "early" second-hit is even lower than $P(gt.eq "1 second hit")$.
Now, we can address the second explanation: if a second-hit occurred, would we reliably observe it?
Assuming the F1 produces 300 F2 offspring, a second-hit mutation in just one F2 would likely be undetectable in the #vlk short-read data, since we require at least 3 reads of support for the "extra allele" at a candidate MAV.
// Lesion-independent second-hits might occur during F1 embryogenesis or early gametogenesis (like the lesion-_dependent_ second-hit depicted in @fig-5) and manifest as mosaic in multiple F2s.
// Since $mu_("SNV")$ represents the total mutation rate across the cell divisions that separate a fertilized zygote from a mature gamete, the probability of an early second-hit is even lower than $P(gt.eq "1 second hit")$,

Admittedly, the simple probability calculations above fail to account for two key features of the #vlk dataset. 
First, we cannot assume that $mu_("SNV") approx 2.9 times 10^(-9)$ in every strain; $mu_("SNV")$ may be higher in strains with loss-of-function mutations in DNA repair or replication genes. 
As discussed in #vlk, however, nearly all repair-deficient strains have mutation rates similar to wild-type (see Supplementary Note 1 in @Volkova2020-gt, as well as \@meier).
A notable exception is the MMR-deficient _mlh-1_ strain, which has an SNV mutation rate nearly 100-fold higher than wild-type @Volkova2020-gt. 
We found six independent MAVs in the offspring of _mlh-1_ mutant strains, raising the possibility that some of these MAVs are a consequence of rare, lesion-independent second hits.

Second, we cannot guarantee that every sequenced animal is a member of the F2 generation. 
Between the time at which an F1 reproduces and the time at which its progeny are sequenced, it's possible that >1 generations of population expansion have elapsed.
// However, assuming it is neutral with respect to fitness, a _de novo_ second-hit in a single F2 should not rise to detectable frequency in future generations. 
As the population of expanded F1 offspring grows with each subsequent generation, so too does the probability of a _de novo_ second-hit in at least one F3 (or even F4) animal.
However, given the growth of the expanded population, rare second-hits in later generations will manifest at even lower population allele frequencies and likely escape detection, too. 

Finally, the fact that we observe 23 strains with multiple MAVs — which would require lesion-independent second-hits at 2 or more existing mutations — suggests that second-hit mutations are unlikely to explain the majority of detected MAVs.


=== Missing MAVs due to the duration of lesion segregation and low sequencing depth

If it segregates into a $Z_2$ or $Z_3$ cell and continues to evade repair, a lesion could also create multi-allelic variants by templating incorrect nucleotides during the later stages of germ cell development (#link(<fig-s3>)[Supp. Fig. 3b]).
These MAVs would be present in correspondingly fewer mature gametes, and therefore present in a smaller fraction of the F1's progeny.
If we were to sequence a small number of pooled F2s, or sequence those pooled F2s to relatively low depth, the MAV might escape detection.
Indeed, we detected only 91 of 139 MAVs after downsampling the #vlk sequencing data to 30X (*Materials and Methods*).

Many lesions likely create _de novo_ mutations that appear biallelic in subsequent generations. 
For example, if a lesion is incorrectly bypassed during the $P_3 #sym.arrow P_4$ cell division, a lesion-mutation duplex would be present in the $P_4$ cell (see inset in @fig-5). 
But if the lesion is repaired during the next cell cycle, the gametes produced by that worm would only contain two possible alleles, and its offspring would appear to be biallelic (@fig-5).
Similarly, an incorrect base could be incorporated opposite the lesion during the zygote #sym.arrow $P_1$ (or $P_1$ #sym.arrow $P_2$, or $P_2$ #sym.arrow $P_3$) division.
If the strand containing the incorrect base continued to segregate into the $P$ lineage — while the lesion-containing strand segregated into a somatic progenitor — the resulting mutation would be fully-resolved (i.e., the incorrect nucleotide and its complement would be present on both strands) in the $P_4$ cell (#link(<fig-s3>)[Supp. Fig. 3c]).
Exactly half of the F1's gametes would possess the incorrect base, and the site would appear to be biallelic among the F2s.
// If they segregate unrepaired for many cell divisions, lesions could also template new mutations during the later stages of gametogenesis.
// These mutations would appear biallelic — and at relatively low variant allele frequency — among the sequenced F2s.
Thus, we suspect that a substantial fraction of biallelic SNVs observed in the #vlk dataset likely result from inherited lesions.
The early zygote probably inherits far more damage than is suggested by MAV prevalence.

// === DNA repair backgrounds that modify lesion persistence

// Small number of samples, but highest number of MAVs seen in strains lacking GG-NER and polymerase $kappa$. #vlk suggest that NER repairs alkylating damage, and without polk-1 (which is pretty good at bypassing in an error free manner), other error-prone TLS polymerase are used for bypass.
// ```
// We postulate that in the absence of Pol κ, the bypass of alkylated adenines has to be achieved by other, error-prone TLS polymerases, leading to increased T > M mutagenesis, particularly in a TpTpT context.
// ```

=== Missing MAVs due to survivor bias
MAVs might also be invisible due to the strength of genotoxin treatment. If a P0 animal were treated with an extremely high dose of mutagen, its F2 progeny could exhibit very high embryonic lethality as a consequence of newly homozygous loss-of-function alleles.
If an F1's gametes are mosaic for multiple derived alleles at a given site, fewer F2 progeny provide us with fewer opportunities to observe those "extra" alleles.
In other words, MAV detection is complicated by survivor bias; high mutagen doses create more lesions, and these lesions might generate multi-allelic variation, but those multiple alleles may not segregate into living offspring.
Ultimately, then, our ability to detect MAVs depends on at least four distinct factors: 1) the random segregation of lesion-containing strands into germline progenitors, 2) the efficiency of lesion repair in the early embryo (i.e., the duration of lesion persistence), 3) the fidelity of translesion synthesis, and 4) the reproductive success of the F1 and its progeny following mutagen exposure.

=== Missing MAVs due to narrow mutation spectra

The spectrum of lesion-dependent mutations could also mask the detection of multi-allelic variants.
For example, error-prone synthesis across EMS lesions almost always creates G:A #sym.arrow C:T mutations @Volkova2020-gt.
Under our proposed model of lesion segregation in the early embryo (@fig-5), a pervasive EMS lesion could template the incorporation of incorrect nucleotides during multiple cell divisions; however, we'd expect each of those events to resolve into the same mutation type (G:A #sym.arrow C:T).
Thus, even if an lesion segregates for multiple cell divisions and templates the incorporation of multiple independent mutations, it might not be detectable as an MAV in the progeny of that F1.
We suspect that the "narrow" spectrum of EMS-induced mutations reduces our ability to detect MAVs at EMS lesions.
On the other hand, DMS and MMS generate a much more "diffuse" mutation spectrum @Volkova2020-gt; if recurrent error-prone bypass of DMS and MMS lesions is more likely to incorporate different nucleotides, we would expect to find more MAVs in the offspring of worms treated with those mutagens.


=== What mechanisms likely lead to multi-allelism?

As suggested in previous studies of lesion segregation @Aitken2020-fy @Anderson2024-fl, we hypothesize that multi-allelic variants (MAVs) arise from error-prone replication over persistent lesions.
In the span of about two hours, the newly formed #cel zygote undergoes five asynchronous and asymmetrical cell divisions @Encalada2000-ju.
The early embryo is highly sensitive to the timing of these divisions, and cell cycle delays can lead to embryonic lethality @Encalada2000-ju.
#cel embryos therefore rely on translesion synthesis (TLS) polymerases to bypass DNA damage that might otherwise stall replication forks and activate cell cycle checkpoints @Holway2006-pd @Roerink2012-ow @Kermi2019-bc.
As a result, inherited lesions may be able to persist for multiple embryonic cell divisions, and each division presents an opportunity for a new, incorrect base to be incorporated.
We hypothesize that a reliance on TLS for DNA damage bypass makes the early #cel embryo susceptible to lesion segregation and the generation of heritable MAVs.  

// We also considered the possibility that "second hit" _de novo_ mutations — a consequence of the background germline mutation rate, rather than error-prone replication of a lesion — could explain the presence of multi-allelic variants. 
// In #cel, the germline mutation rate is approximately $mu = 1 times 10^(-8)$ per base pair, per generation. 
// Assuming an F1 animal possesses $M = 500$ heterozygous _de novo_ mutations, and the F1 produces $N = 300$ offspring, the naive probability of at least one F2 possessing a second _de novo_ mutation at one of those $M$ sites is approximately $1 - (1 - mu)^(M N) = 1.5 times 10^(-3)$.
// To manifest in a sufficient number of sequencing reads, however, that "third" allele would likely need to be present in a much larger fraction of the F1's progeny; as a result, we believe that "second hit" mutations in the F1's offspring are unlikely to explain the presence of MAVs.
// A post-zygotic _de novo_ mutation might also occur during F1 embryogenesis...but the error rate by TLS at lesions is much higher than normal replication, making it more likely that error-prone synthesis over lesions is the culprit.

=== Do some mutagens create more persistent lesions?

Compared to a null expectation, we found that certain mutagens led to a greater enrichment of MAVs than others.
For example, despite causing the highest number of mutations (@fig-2), EMS treatment led to a relatively modest enrichment of MAVs.
Without additional experimental data, it is difficult to conclusively say whether genotoxins like DMS and MMS are more potent engines of multi-allelism or create longer-lasting DNA lesions.
As discussed above, our ability to detect MAVs relies on a combination of factors: the chance segregation of lesion-containing strands into germline progenitors, the efficiency of embryonic DNA repair, the spectrum of mutations introduced opposite lesions, and the lethality induced by a mutagen itself.
Mutagens like EMS almost exclusively create C:G #sym.arrow T:A mutations, and often generate premature stop codons, strong loss-of-function variants, and null alleles @Kutscher2014-ei @Flibotte2010-an.
EMS mutagenesis may therefore prove more lethal to F2 embryos, limiting our ability to sequence the full complement of _de novo_ alleles present in the offspring of an EMS-treated P0.
While we likely failed to observe many of these large-effect alleles due to survivor bias (any worms with lethal null alleles were not sequenced), we did find that EMS-derived SNVs occurred at more conserved nucleotides in the #cel genome (#link(<fig-s4>)[Supp. Fig. 4]).

Moreover, our analysis in this manuscript deals only with single-nucleotide mutations; the mutagens we analyzed also create small numbers of insertions, deletions, and structural variants @Volkova2020-gt.
Certain mutagens are more likely to generate null alleles via these types of mutations, potentially leading to even greater F2 lethality and a reduced ability to detect MAVs.
Since DMS, EMS, and MMS are all alkylating agents, we suspect that survivor bias has a very small effect on MAV detection; however, it may prevent us from detecting a limited number of MAVs in the #vlk data. 

=== Implications for sex-biased mutagenesis

The #vlk dataset is extremely powerful, though it leaves one important question untested: are lesions more likely to be inherited from sperm or egg cells?
Wang et al. (2023) @Wang2023-lg hypothesize that the compacted chromatin architecture of #cel sperm @Marchetti2007-rh renders them incapable of repairing damage caused by ionizing radiation. 
// Indeed, prior work has shown that mature #cel sperm have a limited ability to respond to DNA damage, including oxidative stress @Smith2013-is.
In this study, we analyzed alkylating mutagens that were applied to P0 hermaphrodites at the early young adult (YA) stage of development @Volkova2020-gt.
In #cel hermaphrodites, spermatogenesis and oogenesis occur in sequence; spermatogenesis begins and ends during the L4 larval stage, while oogenesis begins afterward and continues through adulthood @Hubbard2005-ky.
The P0 worms in #vlk were allowed to recover for 24 hours after treatment with alkylating agents; following this recovery period, F1 progeny were collected within 6 hours @Volkova2020-gt.
Based on this treatment timeline, we speculate that most F1 offspring were fertilized by gametes that were either a) mature sperm or b) pachytene-stage oocytes at the time of mutagenesis @Jaramillo-Lambert2007-xm.
MAVs probably derive from persistent lesions inherited from both sperm and oocytes, though we suspect that mature sperm are more susceptible to genotoxin treatment. 

The timing of genotoxin exposure likely has a significant impact on the likelihood of lesion persistence.
Wang _et al._ reported embryonic lethality in the offspring of males irradiated at the late L4 stage (when spermatogenesis is complete), but not in the offspring of males irradiated at the late L3 or early L4 stage (when spermatogenesis is ongoing) @Wang2023-lg. 
This result suggests that repair processes in a gamete progenitor can correct DNA damage relatively quickly. 
Future experiments, in which male and "feminized" hermaphrodites are separately mutagenized at different developmental stages, could provide insight into the relative ability of sperm and oocytes to repair DNA lesions caused by alkylating agents.


=== Implications for human _de novo_ mutagenesis

A recent study of human germline _de novo_ mutation (DNM) reported a positive correlation between maternal age and the number of DNMs on paternal haplotypes @Gao2019-yg. 
This result has been attributed to mutations that occur during early embryogenesis.
Because the early embryo relies on maternally-deposited machinery to replicate and repair DNA, older oocytes may contribute more defective machinery, leading to elevated rates of post-zygotic mutation on both maternal and paternal haplotypes @Braude1988-hc @Dobson2004-ks @Zhang2009-am @Wong2016-un @Gao2019-yg.
Post-zygotic maternal repair of paternal lesions — and its role in generating a wide range of both small and structural _de novo_ mutations — has been studied extensively in mice @Generoso1979-oa @Marchetti2008-xv @Marchetti2015-av, though its contribution to human genetic diversity remains poorly characterized.
We speculate that inherited DNA damage may be an underappreciated source of heritable _de novo_ mutations in humans, particularly if parental gametes are exposed to a mutagen in the weeks or months prior to conception, as suggested previously @Wang2023-lg @Marchetti2008-xv.


=== What about indels and SVs?

Finally, we note that multi-allelic SNVs are not the only kind of multi-allelism that might be caused by a persistent lesion. 
#vlk demonstrated that genotoxins create a diverse range of DNA mutations, from SNVs and multi-nucleotide variants to insertions, deletions, tandem repeat expansions, and larger structural variants. 
Here, as a proof of concept, we focused on three alkylating agents that predominantly generate SNVs. 
Using long-read sequencing technologies, like the PacBio and Oxford Nanopore Technologies platforms, as well as new technologies that enable accurate sequencing in low-complexity regions of the genome, like the Element AVITI platform, we can begin to investigate the myriad consequences of persistent lesions on other kinds of DNA mutation.
For example, a persistent lesion might template the incorporation of two unique SNV alleles, as well as a small deletion; or an SNV allele and two unique indels; and so on.
We anticipate that future studies will clarify the role of persistent DNA damage in generating inherited genetic diversity.

== Acknowledgments

We thank Drs. Bettina Meier and Anton Gartner for assisting with data access.
We also thank Dr. Gartner for helpful feedback on our initial findings and a draft of the manuscript. 
We thank members of the Quinlan Lab for helpful discussions and brainstorming.
Finally, we thank two anonymous reviewers who provided very constructive feedback that significantly improved the manuscript.
Dr. Aaron Quinlan is supported by award R01HG012252 from the National Institutes of Health (NIH).
The computational resources used in this study were partially funded by the NIH Shared Instrumentation Grant 1S10OD021644-01A1.

== Materials and Methods

=== Data and code availability
No new data were generated as part of this study. 
All sequencing data are available on the European Nucleotide Archive (study accessions `ERP000975` and `ERP004086`) and all single-nucleotide variant calls are available in VCF format in Supplementary Data File 6 from #vlk @Volkova2020-gt.
We have distributed a Snakemake @Koster2012-jj pipeline that can be used to reproduce all data processing, statistical analysis, and figure generation, which can be accessed at https://github.com/tomsasani/lesion-segregation. 
Processed data, including filtered SNV mutation calls in each strain, filtered MAVs, and self-contained, interactive Integrative Genomics Viewer reports for each MAV @Robinson2025-gg, are also available at the above GitHub repository.

=== Processing sequencing data from Volkova et al. (2020)

We downloaded FASTQ files for all relevant strains from the European Nucleotide Archive (ENA) using the `fasterq-dump` utility (SRA tools v3.4.1):

```
fasterq-dump -e 4 -p -O /path/to/fastq/dir/ -o $sample_prefix $accession
```

We then filtered the reads (adapter trimming, quality filtering, length filtering, etc.) with FASTP v0.20.1 @Chen2018-ps, using the following command:

```
fastp --in1 /path/to/fastq.1.gz \
      --in2 /path/to/fastq.2.gz \
      --out1 /path/to/fastq.clean.1.gz \
      --out2 /path/to/fastq.clean.2.gz \
      --unpaired1 /path/to/fastq.unpaired.1.gz \
      --unpaired2 /path/to/fastq.unpaired.2.gz \
      --thread $threads \
      -V

```

We aligned the cleaned FASTQ files to the WBcel235/ce11 build of the #cel reference genome (downloaded from the UCSC Genome Browser) using `bwa mem` (v0.7.19-r1273) @Li2013-rn and the Picard toolkit within GATK (v4.6.0) @Picard2019toolkit @DePristo2011-xa to produce sorted, duplicate-marked BAM files:

```
bwa mem \
    -t $threads \
    -K 96000000 \
    -R "read_group_string" \
    /path/to/reference.fa \
    /path/to/fastq.1.clean.gz \
    /path/to/fastq.2.clean.gz \
    | \
gatk SortSam \
    --java-options -Xmx24g \
    --MAX_RECORDS_IN_RAM 5000000 \
    -I /dev/stdin \
    -O /path/to/sorted.bam \
    --SORT_ORDER coordinate \
    --TMP_DIR /path/to/tmpdir \
    --CREATE_INDEX true
  
gatk MarkDuplicates \
     --java-options -Xmx24g \
     -I /path/to/sorted.bam \
     -O /path/to/sorted.dupmarked.bam \
     --TMP_DIR /path/to/tmpdir \
     -M /path/to/metrics.txt

```

We downloaded single-nucleotide variant (SNV) VCF files for every strain (called with respect to the WBcel235/ce11 reference) from the Supplemental Material of #vlk.
We performed additional filtering on these SNV calls by removing SNVs that overlapped repetitive regions annotated by WindowMasker (`windowmaskerSdust` track for `ce11` downloaded from the UCSC Table Browser).
After filtering, we retained a total of 68,796 SNVs.

=== Identifying multi-allelic variants <sec-identifing-mavs>

At every SNV in a particular strain, we used `pysam` v0.23.3  (https://github.com/pysam-developers/pysam) to query the strain's BAM file at the variant position.
We counted the number of sequencing reads that supported a particular single-nucleotide allele at the variant position, excluding the following:

#align(left)[
+ reads with mapping quality < 60
+ bases with Phred-scaled base quality < 20
+ improperly paired reads
+ read pairs aligned to different chromosomes
+ supplementary alignments
+ secondary alignments
+ bases within 5bp of the aligned start or end coordinate of a read
+ reads marked as duplicates
]

// We additionally removed all reads that shared the same aligned start and end coordinates.

=== Calculating the expected number of multi-allelic variants

To determine whether we identified more MAVs than expected given the background rate of Illumina sequencing error and alignment artifacts, we took a simple random sampling approach.
For a given "focal" strain with $S$ SNV mutations, we randomly sampled a BAM file from the complete set of 2,717 strains (excluding the focal strain and any strains with the same genotype as the focal strain). 
We then searched for evidence of multi-allelic variants at all $S$ sites using that random strain's reads, as described #link(<sec-identifing-mavs>)[above]. 
We repeated this process 100 times for every focal strain.
We considered any non-reference read evidence in a random strain as support for a "spurious" MAV.
In each of the 100 trials, we calculated the total number of spurious MAVs observed across the alkylation-treated strains.

=== Testing for the presence of index hopping

One possible explanation for the presence of multi-allelic variants (MAVs) is "index hopping," a phenomenon that occurs in multiplexed Illumina sequencing runs @Costello2013-kc. 
Many of the mutagenized strains in #vlk were barcoded and run in a multiplexed library. 
After sequencing, these sample barcodes were used to "demultiplex" the reads, assigning each read to the sample from whom it originated. 
However, during Illumina sequencing runs, sample indices can occasionally "hop" from one sample to another on a flow cell, meaning that reads from one sample are incorrectly assigned to another sample. 
To test for the possibility that index hopping could explain the presence of MAVs in our datasets, we iterated over each of the 139 MAVs identified in strains treated with DMS, EMS, and MMS. 
At each MAV, we searched for evidence of the non-reference alleles in every other strain's alignments (n = 2,717) using `pysam` v0.23.3.
We did not find any evidence that non-reference alleles at MAVs were segregating in other #vlk strains.

==== Measuring strand bias
At every biallelic SNV, we counted the number of reads supporting the alternate allele that were aligned to the forward and reverse strand.
We performed a binomial test for strand bias using `scipy.stats` as follows:

```
binom = ss.binomtest($n_fwd, $n_fwd + $n_rev, p=0.5)
```

We considered a site with a binomial $p < 0.05$ to have significant strand bias.
At every candidate multi-allelic variant, we performed a similar test for strand bias using the number of reads supporting each alternate allele.
We then compared the count of strand-biased sites in the biallelic and multi-allelic callsets using a Chi-square contingency table:

\

#align(center)[
  #table(
    columns: (auto, auto, auto),
    inset: 6pt,
    align: horizon,
    table.header(
      [], [*strand biased*], [*not strand biased*],
    ),
    [*biallelic*], "6,152", "62,505",
    [*multiallelic*], "16", "123",
  )]

\

We observed similar numbers of biallelic and multi-allelic sites with significant strand bias ($chi^2$ $p = 0.37$).

// ==== Generating a new SNV callset using DeepSomatic

// Because our MAV detection pipeline relied on single-nucleotide _de novo_ mutation calls from #vlk, we wanted to ensure that we could replicate our results using an orthogonal SNV callset.
// As in #vlk, we used a somatic variant calling algorithm to identify SNVs present in genotoxin-treated strains and absent from untreated controls. 
// While #vlk used the Cancer Variants through Expectation Maximization (CaVEMan) tool for variant calling, we applied DeepSomatic v1.10.0 @Park2025-gs, a deep-learning program for somatic mutation detection based upon DeepVariant @Poplin2018-dq. 

// We called SNVs in each strain via Singularity using the following command:

// ```
// singularity exec --cleanenv \
//         -H $SINGULARITY_TMPDIR \
//         -B /usr/lib/locale/:/usr/lib/locale/ \
//           /path/to/deepsomatic.sif \
//           run_deepsomatic \
//               --model_type WGS \
//               --num_shards $threads \
//               --reads_normal /path/to/control.cram \
//               --reads_tumor /path/to/treated.cram \
//               --output_vcf /path/to/output.vcf \
//               --sample_name_tumor $treated_sample_name \
//               --sample_name_normal 'control' \
//               --ref /path/to/ce11.fa \
//               --intermediate_results_dir /path/to/intermediate/dir/
// ```

// We applied similar filters as in #vlk:

// 1. genotype quality (GQ) in the treated sample >= 20
// 2. variant cannot be seen in any other sequenced strain
// 3. variant cannot overlap a repeat region as defined in the `windowmaskerSdust` UCSC track

==== Downsampling experiments

We used `mosdepth` (v0.3.14) @Pedersen2018-dc to calculate average genome-wide sequencing depth in every strain from #vlk. 
```
mosdepth -t $threads \
         -nx \
         -f /path/to/reference.fa \
         $prefix \
         /path/to/input.cram
```
Most strains were sequenced to a genome-wide average of \~90X, but many were sequenced to an average of \~30X.
Sequencing coverage was highly correlated with the platform on which samples were processed; most strains with high coverage were sequenced on the Illumina HiSeq 2000 platform, while those with lower coverage were sequenced on Illumina HiSeq X Ten.
Because we require at least three reads of support to confidently detect multi-allelic variants (MAVs), increased sequencing depth would likely give us greater power to detect MAVs (especially if the "third" allele was introduced later during gametogenesis, and fewer F2 progeny harbor the allele).
To test for the effects of both sequencing coverage and sequencing platform on MAV detection, we downsampled every strain's CRAM file to an average of 30X depth using `samtools` (v1.16) @Li2009-ge:

```
 samtools view --write-index \
               -C \
               -s $downsampling_factor \
               -T /path/to/reference.fa \
               -@ $threads \
              -o /path/to/output.cram \
              /path/to/input.cram
```
where `$downsampling_factor` was calculated as $min(0.999, (30/D_i))$, where $D_i$ is the average genome-wide depth in strain $i$.
We then searched for MAVs in each strain as described above, using downsampled CRAMs in place of the strains' original CRAMs.
We note that our downsampling experiments are imperfect, because we searched for MAVs at the ostensibly biallelic SNVs originally identified in #vlk.
These SNVs were identified using the original alignments for each strain (which, in some cases, were sequenced to very high depth). 
For the purposes of this experiment, we assume that all of the original SNVs identified in #vlk would be detectable using a downsampled 30X alignment.

// ==== Testing for an effect of sequencing platform on MAV detection
// The #vlk strains were not randomly assigned to either the HiSeq 2000 or HiSeq X Ten platforms.
// To determine whether our ability to detect MAVs was impacted by sequencing platform, we therefore could only compare strains subject to identical treatment regimes (that is, strains with the same genotype, treated with the same mutagen at the same dose).
// We identified 14 groups of strains belonging to the exact same treatment regimes.
// Each group comprised between 2 and 4 strains; every strain in a group corresponded to the same genotype, mutagen, and mutagen dose.
// Every group contained at least one strain sequenced on HiSeq 2000 and at least one sequenced on HiSeq X Ten.
// Among the strains sequenced on the HiSeq 2000 platform, we observed 6 MAVs out of N total SNVs.
// This was not significantly different than the number we'd expect to see if we randomly assigned strains to a sequencing platform ($p = 0.14$).


#pagebreak()

#bibliography("Paperpile - References - Aug 25.bib", style: "plos")

#include "supp.typ"



// === Combinatorial genetic diversity

// As reported in Aitken et al. (2020), multi-allelic mutations are not the only consequence of persistent DNA lesions.
// In a single round of DNA replication, error-prone translesion synthesis polymerases might incorporate an incorrect base opposite a DNA lesion but pass over a nearby lesion _without_ incorporating an incorrect base.
// As a result, lesions in close proximity can generate "combinatorial" genetic diversity; both mutated sites might appear bi-allelic, but due to inconsistent TLS bypass, they create three or more distinct haplotypes.
// Across the X strains treated with DMS, EMS, or MMS, we found 63 pairs of SNVs with evidence of combinatorial genetic diversity, providing further evidence that many DNA lesions persist unrepaired from P0 to F1.

// === Greater levels of multi-allelism in NER-deficient strains
// The longer a lesion persists, the more opportunities it has to become a template for the incorporation of a second "incorrect" base. 
// We hypothesized that multi-allelism would be more frequent in strains lacking the ability to efficiently remove lesions — i.e., those lacking nucleotide excision repair (NER) or base excision repair (BER) machinery.
// Most strains mutagenized with EMS did not exhibit higher levels of multi-allelism than expected by random chance. 
// However, EMS-derived MAVs were significiantly enriched in _xpa-1_ and _xpf-1_ KOs, and and DMS-derived MAVs were significantly enriched in _xpc-1_ and _xpf-1_ KOs.
// _xpf-1_ mutants are deficient in both global genome nucleotide excision repair (GG-NER) and transcription-coupled NER (TC-NER), while _xpc-1_ mutants are only deficient in the former and _xpa-1_ are deficient in the latter.
// DMS-derived MAVs were also highly enriched in _polk-1_ mutants, who lack a mostly error-free TLS polymerase. Volkova et al. (2020) postulated that in the absence of _polk-1_, other error-prone TLS polymerases like _rev-3_ must pick up the slack.

// === The multi-allelic mutation spectrum differs across alkylating agents

// The three alkylating agents we tested leave behind different kinds of DNA lesions. EMS is an ethylating agent that primarily creates $O^6$-ethyl guanine lesions, as well as small amounts of $N^3$-ethyl adenine (http://www.ncbi.nlm.nih.gov/entrez/query.fcgi?cmd=Retrieve&db=PubMed&dopt=Abstract&list_uids=16748923), while MMS and DMS are both methylating agents that predominantly generate $N^7$-methyl guanine, $N^3$-methyl adenine, and $O^6$-methyl guanine (http://www.ncbi.nlm.nih.gov/entrez/query.fcgi?cmd=Retrieve&db=PubMed&dopt=Abstract&list_uids=2195323). Because these three genotoxins preferentially attack different nucleotides, we hypothesized that the  spectrum of MAVs might differ between mutagenized strains.
