# External benchmarks for short-clip claim verification

29 November 2026. Focused review of visual role and audiovisual benchmarks.

## Scope

Find independent short-video tests of semantic roles and audiovisual binding, and find obtainable instance-level training annotations.

- Which existing tests change a binding while keeping both candidate entities visible?
- Which questions require evidence from both vision and speech or sound?
- Which official annotations and clips are available, and which can be used for supervised training?
- Which benchmark scores can be compared directly with published baselines?

## Recommendation

Use AV-SpeakerBench as the external cross-modal test. Start with questions about what someone says before, while, or after a visible action. Keep the authors’ option format for the benchmark result. Convert a small reviewed subset into claims separately so we can inspect predicates and local evidence. Compare full input, vision alone, audio alone, and text alone. A correct answer can sometimes be inferred from the wording or one stream.

For visual binding, VELOCITI is the closest match. Prioritize its agent binding and coreference tests if access is available. Keep each published positive and contrast caption and report its official protocol. The official Hugging Face repository is gated. The fetch returned HTTP 401. The authors’ release provides evaluation data.

Charades gives immediately obtainable video and action annotations. We use it to build a small checked person–object diagnostic with same-clip swaps. We fetched individual videos by byte range from the original archive. Treat this as a separately annotated diagnostic and group related recordings by performer or scene. The overall Charades action benchmark measures a different task.

Keep MicroVENT as the natural-claim evaluation. Use an external official test to establish transfer and a separately labeled set to show whether grounded supervision helps. A reviewed visual diagnostic and official audiovisual test answer complementary questions.

## Evidence

### VELOCITI

Assess whether videos strictly entail positive and contrast captions. Seven tests on 10-second VidSitu movie clips use semantic roles and include distractors already present in the video. Agent binding and cross-event coreference test associations beyond recognizing separate names and actions.

Closest visual test to our method. Keep the official test and scoring. The current author release is gated and returned HTTP 401 without access. [Saravanan et al., CVPR 2025](https://www.cs.toronto.edu/~makarand/papers/CVPR2025_VELOCITI.pdf)

### See, Hear, and Understand (AV-SpeakerBench)

Test whether a model can associate a person in the picture with the right speech and time. Human-curated questions cover who speaks, what is said, and what is visible or happens at the time. 3,212 multiple-choice questions. Authors report the best performance among tested systems for Gemini 2.5 Pro.

Best accessible test for depicted actions tied to speech. Use original questions and official multiple-choice answers, and separate converted claims as a diagnostic. [Nguyen et al., CVPR Findings 2026](https://arxiv.org/abs/2512.02231)

### Hollywood in Homes (Charades)

Study activities performed in home settings. Crowd-recorded videos provide captions, actor IDs, and start and end times for action classes. The dataset has 9,848 videos and 157 action classes.

Good source for checked training examples and visual role swaps. Crowd labels for holding overlap even when only one person holds both objects or a prop is mislabeled. Verify each proposed assignment. [Sigurdsson et al., ECCV 2016](https://arxiv.org/abs/1604.01753)

### Action Genome

Represent actions as relationships that change over time. Provides object boxes and subject–relationship–object annotations for sampled Charades frames. Supports evaluation of spatial-temporal scene graphs and transfer to action recognition.

Useful to scale local visual training annotations. It shares Charades footage, so split by original recording and keep it separate from the Charades test cohort. [Ji et al., CVPR 2020](https://openaccess.thecvf.com/content_CVPR_2020/html/Ji_Action_Genome_Actions_As_Compositions_of_Spatio-Temporal_Scene_Graphs_CVPR_2020_paper.html)

### ST-HOI (VidHOI)

Detect interactions between a person and an object in continuous video. Adds frame-level and trajectory-level human–object annotations converted from VidOR. Authors report a baseline for localizing interactions in the video.

Good source of labeled visual relations if VidOR media can be obtained. Additional false swaps need review. [Chiou et al., CVPR Workshop on Visual Understanding by Learning From Web Data 2021](https://arxiv.org/abs/2105.11731)

### Spatial-Temporal Human-Object Interaction Detection (VidOR-HOID)

Tie fine-grained interaction classes to explicit person and object trajectories. Creates a benchmark from VidOR and evaluates interaction and trajectory recognition. Reports 10,831 annotated interaction instances.

Useful if bounding boxes and tracks are needed later. A label of interaction detection alone does not test claim parsing or multimodal composition. [Sun et al., arXiv preprint 2025](https://arxiv.org/abs/2508.17270)

### VideoCon

Detect plausible textual changes that break video-caption alignment. Contrast captions cover objects, actions, relations, event order, and other edits, with a held-out set of human-written contrasts. Reports a 12-point AUC improvement for the authors’ trained model on human-generated contrasts.

Useful visual backup and a broader caption verifier baseline. Some negatives omit an entity altogether. Audit a relation subset if testing plausible swaps. [Bansal et al., CVPR 2024](https://arxiv.org/abs/2311.10111)

### VITATECS

Distinguish videos that require temporal perception from static shortcuts. Pairs short video descriptions with counterfactual descriptions changing one temporal concept. Reports deficits across temporal concepts even in recent-at-publication video models.

Useful short visual time controls. We would need separate annotation for local participant assignments. [Li et al., ECCV 2024](https://www.ecva.net/papers/eccv_2024/papers_ECCV/html/8910_ECCV_2024_paper.php)

### WorldSense

Test general audiovisual and textual reasoning over a broad set of videos. Uses manually written multiple-choice questions across 26 task types. The first paper version reports 1,662 videos and 3,172 questions.

Reserve for a broader comparison. First verify which questions have short supplied evidence and actually need both audio and video. [Hong et al., arXiv release 2025](https://arxiv.org/abs/2502.04326)

### Do Modern Video-LLMs Need to Listen?

Measure which audiovisual benchmarks still work with media channels removed. Uses audio, visual, and text-only comparisons and releases filtered audiovisual evaluation examples. The paper and code show that audio removal has little effect on some widely used benchmark subsets.

Adopt the ablation design. Consider AVQA-Hard for sound plus vision after checking item-level evidence requirements. [Kim and Seo, Interspeech 2026](https://arxiv.org/abs/2509.17901)

## Open questions

- External official labels usually give a verdict or correct option. Grounded relation labels still need a separate training source.
- A benchmark titled audiovisual can still be solved from one stream. Test both unimodal controls and show failure cases.
- No single accessible dataset here simultaneously gives natural claims, local labels, and verified need for multiple streams. Use two external evaluations and keep the MicroVENT analysis.
