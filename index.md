---
title: Yan Wang (王琰)
description: Independent Researcher
---

I’m an independent researcher studying how language models learn from experience. My work explores what a model should keep in context, what it can forget, and what it can store in its weights.

Previously, I was a principal research scientist at Tencent AI Lab, where I led research on long-term memory architectures with the Hunyuan team. At miHoYo (2022–2024), I worked on role-playing language models. Before that, I studied retrieval-augmented generation at Tencent AI Lab (2017–2022). I received my Ph.D. from City University of Hong Kong in July 2017 under the supervision of Prof. Hanxiong Li.

yanwang.branden (at) gmail.com · [GitHub](https://github.com/libertywing) · [Hugging Face](https://huggingface.co/libertywing)

[News](#news) · [Selected publications](#selected-publications) · [Interns](#interns) · [Collaborators](#collaborators)

## News

- **Dec 2026** · [Endless-Harness](https://arxiv.org/abs/2612.22220) adds a Context Manager and a Skill Router to DeepSeek Harness (DSH). On four scientific benchmarks, the Context Manager alone improved scores by an average of 11.6% relative to standard DSH with DeepSeek-V4.1-Flash.
- **Nov 2026** · [Loop Residuals](https://arxiv.org/abs/2611.31094) let a pretrained model reuse the outputs of earlier passes through the same layers. At 2× compute on Qwen3-30B-A3B-Base, LoopRes scored 60.6 on average across five benchmarks, up from 55.1 with supervised fine-tuning.
- **Oct 2026** · I released [TraceForge](https://arxiv.org/abs/2610.29680). Given a prompt and a teacher’s answer, it generates a reasoning trace in the style of the student model’s family. The [training data](https://huggingface.co/datasets/libertywing/TraceForge-Fable-5-Reasoning-Cursor) are available on Hugging Face.
- **Jul 2026** · [HiLS-Attention](https://arxiv.org/abs/2607.02980) learns which passages to retrieve as it learns to predict the next token.
- **Jul 2026** · DeepSeek’s [DSpark paper](https://arxiv.org/abs/2607.05147) cites [AutoMTP](https://github.com/Zacks917/AutoMTP_vLLM), a vLLM implementation that predicts when to stop drafting tokens during speculative decoding.
- **Jun 2026** · We released [FlashMemory-DeepSeek-V4](https://arxiv.org/abs/2606.09079). Lookahead Sparse Attention predicts which parts of the KV cache the model will need next. At one million tokens, this cut GPU memory for the KV cache by 90% in our tests.
- **Feb 2026** · [Locas](https://arxiv.org/abs/2602.05085) stores past context in a small set of parameters. [The Pensieve Paradigm](https://arxiv.org/abs/2602.12108) and [Free()LM](https://arxiv.org/abs/2602.08030) teach models to manage their own context and discard redundant reasoning.

<details markdown="1">
<summary>Earlier news (2021–2025)</summary>

- **Nov 2025** · We introduced [The End of Manual Decoding](https://arxiv.org/abs/2510.26697), now an ICLR 2026 paper.
- **Sep 2025** · I spoke with [机器之心](https://mp.weixin.qq.com/s/HYoyAJ5tV5FivXqeL0Vqjw) about the future of language model memory.
- **Jul 2025** · [Predicting Events in MOBA Games](https://arxiv.org/abs/2012.09424) received a **Best Paper Award nomination** from IEEE Transactions on Games.
- **May 2025** · We announced our IJCAI 2025 tutorial on hallucinations in role-playing language models.
- **Jan 2025** · Our work on parallel context encoding includes [Block-Attention](https://arxiv.org/abs/2409.15355) and [Attention Entropy](https://aclanthology.org/2025.acl-long.485/).
- **Jul 2024** · COLM accepted our [Temp-LoRA paper](https://arxiv.org/abs/2401.11504), first released in January 2024.
- **Nov 2023** · [Large Language Models Meet Harry Potter](https://aclanthology.org/2023.findings-emnlp.570/) appeared in Findings of EMNLP.
- **Jan 2023** · ICLR accepted [Copy Is All You Need](https://arxiv.org/abs/2307.06962).
- **Sep 2022** · NeurIPS accepted [A Contrastive Framework for Neural Text Generation](https://arxiv.org/abs/2202.06417).
- **2022** · We organized tutorials on retrieval-augmented text generation at CCL, SIGIR and IJCAI.
- **Apr 2022** · We launched [Effidit (文涌)](https://effidit.qq.com/), an AI writing assistant.
- **Jul 2021** · [Neural Machine Translation with Monolingual Translation Memory](https://aclanthology.org/2021.acl-long.567/) won an **ACL Outstanding Paper Award**.

</details>

<a id="selected-publications-corresponding-author-or-project-lead"></a>

## Selected Publications

[Memory](#memory-and-long-context) · [Agents and reasoning](#agents-and-reasoning) · [Retrieval](#retrieval-and-generation) · [Game AI](#game-ai) · [Math](#math-word-problems)

\* Corresponding author or project lead.

### Memory and Long Context

In [Temp-LoRA](https://arxiv.org/abs/2401.11504), we trained a temporary adapter on earlier passages during generation. This let a model draw on text that had already left its context window. Our later work asks how models can decide for themselves what to remember.

- [Hierarchical Sparse Attention Done Right: Toward Infinite Context Modeling](https://arxiv.org/abs/2607.02980). arXiv 2026. [Code](https://github.com/Tencent-Hunyuan/HiLS-Attention) · [Model](https://huggingface.co/tencent/HiLS-Attention-7B)
  <br>Xiang Hu, Xinyu Wei, Hao Gu, Minshen Zhang, Tian Liang, Huayang Li, Lei Zhu, **Yan Wang**, Sirui Han, Yushi Bai, Kewei Tu, Haitao Mi, Leo Liang.

- [FlashMemory-DeepSeek-V4: Lightning Index Ultra-Long Context via Lookahead Sparse Attention](https://arxiv.org/abs/2606.09079). Technical report, 2026. [Code](https://github.com/libertywing/FlashMemory-Deepseek-V4) · [Indexer weights](https://huggingface.co/libertywing/FlashMemory-Deepseek-V4)
  <br>**Yan Wang**\*, Qifan Zhang, Jiachen Yu, Tian Liang, Dongyang Ma, Xiang Hu, Zibo Lin, Chunyang Li, Zhichao Wang, Miao Peng, Nuo Chen, Jia Li, Yujiu Yang, Haitao Mi, Dong Yu.

- [The Pensieve Paradigm: Stateful Language Models Mastering Their Own Context](https://arxiv.org/abs/2602.12108). ICLR 2026. [StateLM code](https://github.com/xyliu-cs/StateLM) · [Models](https://huggingface.co/collections/lindsay21/statelm)
  <br>Xiaoyuan Liu, Tian Liang, Dongyang Ma, Deyu Zhou, Haitao Mi, Pinjia He, **Yan Wang**\*.

- [Free(): Learning to Forget in Malloc-Only Reasoning Models](https://arxiv.org/abs/2602.08030). arXiv 2026. [Code](https://github.com/TemporaryLoRA/FreeLM) · [Data](https://huggingface.co/datasets/ldsjmdy/FreeLM)
  <br>Yilun Zheng, Dongyang Ma, Tian Liang, Jiahao Xu, Xinting Huang, Lihui Chen, Haitao Mi, **Yan Wang**\*.

- [Locas: Your Models are Principled Initializers of Locally-Supported Parametric Memories](https://arxiv.org/abs/2602.05085). Tencent AI Lab technical report, 2026.
  <br>Sidi Lu, Zhenwen Liang, Dongyang Ma, **Yan Wang**\*, Haitao Mi, Dong Yu.

- [Block-Attention for Efficient Prefilling](https://arxiv.org/abs/2409.15355). ICLR 2025. [Code](https://github.com/TemporaryLoRA/Block-Attention) · [Models and data](https://huggingface.co/collections/ldsjmdy/block-attention-67c1b8def55c70c3eb23bbea)
  <br>Dongyang Ma, **Yan Wang**\*, Tian Lan.

- [Attention Entropy is a Key Factor: An Analysis of Parallel Context Encoding with Full-attention-based Pre-trained Language Models](https://arxiv.org/abs/2412.16545). ACL 2025. [Proceedings](https://aclanthology.org/2025.acl-long.485/)
  <br>Zhisong Zhang, **Yan Wang**, Xinting Huang, Tianqing Fang, Hongming Zhang, Chenlong Deng, Shuaiyi Li, Dong Yu.

- [With Greater Text Comes Greater Necessity: Inference-Time Training Helps Long Text Generation](https://arxiv.org/abs/2401.11504). COLM 2024. [Temp-LoRA code](https://github.com/TemporaryLoRA/Temp-LoRA) · [QbitAI](https://www.qbitai.com/2024/02/118321.html)
  <br>**Yan Wang**, DM, Deng Cai.

### Agents and Reasoning

How can an agent check a decision against evidence it saw thousands of steps ago? In [Endless-Harness](https://github.com/endless-frontic/endless-plugins), a second agent tracks the evidence in parallel. When it summarizes a passage, it keeps a link to the original so the main agent can check the details.

- [Endless-Harness: Parallel Context Management and On-Demand Skill Routing for Long-Horizon Agents](https://arxiv.org/abs/2612.22220). arXiv 2026. [Plugins](https://github.com/endless-frontic/endless-plugins) · [Context Manager](https://github.com/endless-frontic/endless-memory) · [Skill Router](https://github.com/endless-frontic/endless-math-physics)
  <br>**Yan Wang**, Guo Chen, Yijun Lu, Yichen Xiong, Ziyue Wang, Yifu Xu, Linfeng Zhang, Siheng Chen.

- [Unlocking the Power of Loops in Pretrained LLMs with Loop Residuals](https://arxiv.org/abs/2611.31094). arXiv 2026. [Code](https://github.com/NUS-HPC-AI-Lab/LoopRes) · [Model](https://huggingface.co/oahzxl/LoopRes-Qwen3-1.7B) · [Data](https://huggingface.co/datasets/oahzxl/LoopRes-Qwen3-SFT)
  <br>Xuanlei Zhao, Hailun Xu, Kai Wang, Yang Luo, Yingxuan Ren, Zirui Zhu, Yuxuan Lou, Kun Xu, **Yan Wang**, Kanchan Sarkar, Yang You.

- [TraceForge: Distilling with Your Own Thinking](https://arxiv.org/abs/2610.29680). arXiv 2026. [Data](https://huggingface.co/datasets/libertywing/TraceForge-Fable-5-Reasoning-Cursor)
  <br>**Yan Wang**.

- [The End of Manual Decoding: Towards Truly End-to-End Language Models](https://arxiv.org/abs/2510.26697). ICLR 2026.
  <br>Zhichao Wang, Dongyang Ma, Xinting Huang, Deng Cai, Tian Lan, Jiahao Xu, Haitao Mi, Xiaoying Tang, **Yan Wang**\*.

<a id="retrieval-guided-dialogue-generation"></a>

### Retrieval and Generation

Our early dialogue models built a response from the structure of a retrieved example. In *Copy Is All You Need*, we introduced CoG, a model that generates text by copying words and phrases from a text collection. DeepSeek’s [Engram paper](https://arxiv.org/abs/2601.07372) discusses CoG alongside REALM and RETRO as approaches to non-parametric memory.

- [Copy Is All You Need](https://arxiv.org/abs/2307.06962). ICLR 2023. [CoG code](https://github.com/gmftbyGMFTBY/Copyisallyouneed) · [Zhihu](https://zhuanlan.zhihu.com/p/647457020)
  <br>Tian Lan, Deng Cai, **Yan Wang**\*, Heyan Huang, Xian-Ling Mao.

- [Neural Machine Translation with Monolingual Translation Memory](https://aclanthology.org/2021.acl-long.567/). ACL 2021. **Outstanding Paper Award**. [Code](https://github.com/jcyk/copyisallyouneed) · [Coverage](https://www.jiqizhixin.com/articles/2021-08-05-4)
  <br>Deng Cai, **Yan Wang**\*, Huayang Li, Wai Lam, Lemao Liu.

- [Prototype-to-Style: Dialogue Generation with Style-Aware Editing on Retrieval Memory](https://arxiv.org/abs/2004.02214). IEEE/ACM Transactions on Audio, Speech, and Language Processing, 2021.
  <br>Yixuan Su, **Yan Wang**, Simon Baker, Deng Cai, Xiaojiang Liu, Anna Korhonen, Nigel Collier.

- [Retrieval-guided Dialogue Response Generation via a Matching-to-Generation Framework](https://aclanthology.org/D19-1195/). EMNLP 2019. [Code](https://github.com/jcyk/seqgen)
  <br>Deng Cai, **Yan Wang**\*, Wei Bi, Zhaopeng Tu, Xiaojiang Liu, Shuming Shi.

- [Skeleton-to-Response: Dialogue Generation Guided by Retrieval Memory](https://aclanthology.org/N19-1124/). NAACL 2019. [2018 preprint](https://arxiv.org/abs/1809.05296) · [Code](https://github.com/jcyk/Skeleton-to-Response)
  <br>Deng Cai, **Yan Wang**\*, Wei Bi, Zhaopeng Tu, Xiaojiang Liu, Wai Lam, Shuming Shi.

### Game AI

For live *Honor of Kings* commentary, we built models that predict match outcomes and explain which factors influenced those predictions. I also study how language models can play characters and run games from written rules.

- [The Oscars of AI Theater: A Survey on Role-Playing with Language Models](https://arxiv.org/abs/2407.11484). arXiv 2024. [Reading list](https://github.com/nuochenpku/Awesome-Role-Play-Papers)
  <br>Nuo Chen, **Yan Wang**\*, Yang Deng, Jia Li.

- [Instruction-Driven Game Engines on Large Language Models](https://arxiv.org/abs/2404.00276). arXiv 2024. [EMNLP 2024 poker demo](https://aclanthology.org/2024.emnlp-demo.51/) · [Coverage](https://www.jiqizhixin.com/articles/2024-04-17-5)
  <br>Hongqiu Wu, **Yan Wang**\*, Xingyuan Liu, Hai Zhao, Min Zhang.

- [Large Language Models Meet Harry Potter: A Dataset for Aligning Dialogue Agents with Characters](https://aclanthology.org/2023.findings-emnlp.570/). Findings of EMNLP 2023.
  <br>Nuo Chen, **Yan Wang**, Haiyun Jiang, Deng Cai, Yuhan Li, Ziyang Chen, Longyue Wang, Jia Li.

- [Predicting Events in MOBA Games: Prediction, Attribution, and Evaluation](https://arxiv.org/abs/2012.09424). IEEE Transactions on Games, 2023. **Best Paper Award nominee, 2025**.
  <br>Zelong Yang, **Yan Wang**\*, Piji Li, Shaobin Lin, Shuming Shi, Shao-Lun Huang, Wei Bi.

- [Interpretable Real-Time Win Prediction for Honor of Kings, a Popular Mobile MOBA Esport](https://arxiv.org/abs/2008.06313). IEEE Transactions on Games, 2022.
  <br>Zelong Yang, Zhufeng Pan, **Yan Wang**\*, Deng Cai, Shuming Shi, Shao-Lun Huang, Wei Bi, Xiaojiang Liu.

### Math Word Problems

In our early work on mathematical reasoning, we trained neural networks to translate word problems into equations and then explored how to generate the expression tree directly.

- [Translating a Math Word Problem to a Expression Tree](https://aclanthology.org/D18-1132/). EMNLP 2018.
  <br>Lei Wang, **Yan Wang**, Deng Cai, Dongxiang Zhang, Xiaojiang Liu.

- [Deep Neural Solver for Math Word Problems](https://aclanthology.org/D17-1088/). EMNLP 2017.
  <br>**Yan Wang**, Xiaojiang Liu, Shuming Shi.

### Multi-turn Dialogue Understanding

- [Dialogue Response Selection with Hierarchical Curriculum Learning](https://arxiv.org/abs/2012.14756). ACL 2021.
  <br>Yixuan Su, Deng Cai, Qingyu Zhou, Zibo Lin, Simon Baker, Yunbo Cao, Shuming Shi, Nigel Collier, **Yan Wang**\*.

- [The World is Not Binary: Learning to Rank with Grayscale Data for Dialogue Response Selection](https://aclanthology.org/2020.emnlp-main.741/). EMNLP 2020.
  <br>Zibo Lin, Deng Cai, **Yan Wang**\*, Xiaojiang Liu, Hai-Tao Zheng, Shuming Shi.

- [Improving Open-Domain Dialogue Systems via Multi-Turn Incomplete Utterance Restoration](https://aclanthology.org/D19-1191/). EMNLP 2019.
  <br>Zhufeng Pan, Kun Bai, **Yan Wang**\*, Lianqiang Zhou, Xiaojiang Liu.

### Persona-based Dialogue Generation

- [BoB: BERT Over BERT for Training Persona-based Dialogue Models from Limited Personalized Data](https://arxiv.org/abs/2106.06169). ACL 2021.
  <br>Haoyu Song, **Yan Wang**, Kaiyan Zhang, Wei-Nan Zhang, Ting Liu.

- [Profile Consistency Identification for Open-domain Dialogue Agents](https://aclanthology.org/2020.emnlp-main.539/). EMNLP 2020.
  <br>Haoyu Song, **Yan Wang**, Wei-Nan Zhang, Zhengyu Zhao, Ting Liu, Xiaojiang Liu.

- [Generate, Delete and Rewrite: A Three-Stage Framework for Improving Persona Consistency of Dialogue Generation](https://aclanthology.org/2020.acl-main.516/). ACL 2020.
  <br>Haoyu Song, **Yan Wang**, Wei-Nan Zhang, Xiaojiang Liu, Ting Liu.

### Text Generation

- [Effidit: Your AI Writing Assistant](https://arxiv.org/abs/2208.01815). Technical report, 2022. [ACL 2023 demo](https://aclanthology.org/2023.acl-demo.49/) · [Product](https://effidit.qq.com/)
  <br>Shuming Shi, Enbo Zhao, Duyu Tang, **Yan Wang**, Piji Li, Wei Bi, Haiyun Jiang, Guoping Huang, Leyang Cui, Xinting Huang, Cong Zhou, Yong Dai, Dongyang Ma.

- [A Contrastive Framework for Neural Text Generation](https://arxiv.org/abs/2202.06417). NeurIPS 2022.
  <br>Yixuan Su, Tian Lan, **Yan Wang**, Dani Yogatama, Lingpeng Kong, Nigel Collier.

- [Non-autoregressive Text Generation With Pre-trained Language Models](https://arxiv.org/abs/2102.08220). EACL 2021.
  <br>Yixuan Su, Deng Cai, **Yan Wang**, David Vandyke, Simon Baker, Piji Li, Nigel Collier.

### Speech and NLP

- [Automatic Prosody Annotation with Pre-Trained Text-Speech Model](https://arxiv.org/abs/2206.07956). Interspeech 2022.
  <br>Ziqian Dai, Jianwei Yu, **Yan Wang**\*, Nuo Chen, Yanyao Bian, Guangzhi Li, Deng Cai, Dong Yu.

## Interns

#### Current Interns
- Qifan Zhang(HKUST-GZ)
- Zhichan Wang(CUHKSZ)

#### Past Interns
- Zhiwei He (CUHK, 06/25 - 12/25)
- [Xiaoyuan Liu](https://xyliu-cs.github.io/)(CUHKSZ, 06/2025 - 03/2026)
- [Hongqiu Wu](https://bcmi.sjtu.edu.cn/home/wuhongqiu/) (Annuttacon, Shanghai Jiao Tong University, 09/2023 - 06/2024)
- Wenyang Hui (Graduate student at ShanghaiTech University, 09/2023 - 08/2024)
- [Chengyue Jiang](https://jeffchy.github.io/) (**miHoYo**, ShanghaiTech University, 05/2023 - 08/2024)
- Xiaotian Qi (**miHoYo**, Communication University of China, 12/2022 - 08/2024)
- [jiaan Wang](http://wangjiaan.cn/) (**miHoYo**, Soochow University, 08/2022 - 04/2023)
- [Zhiling Zhang](https://github.com/blmoistawinde) (**miHoYo**, Shanghai Jiao Tong University, 08/2022 - 04/2023)
- [Xinting Huang](https://timhuang1.github.io/) (**Tencent AI Lab** and Tencent Hunyuan, University of Melbourne, 04/2022 - 08/2022)
- Tian Lan (Alibaba Cloud, Beijing Institute of Technology, 05/2021 - 06/2023)
- Junxin Li (Tencent and Huawei, Tsinghua University 10/2021-12/2022)
- Dongyang Ma (**Tencent AI Lab** and **miHoYo**, Harbin Institute of Technology, 05/2021 - 08/2024)
- [Nuo chen](https://nuochenpku.github.io/) (principal research scientist at Tencent HunYuan, PhD student at HKUST, 11/2021 - 09/2022)
- Ziqian Dai (China Telecom, Beijing University, 10/2021 - 05/2022)
- [Deng Cai](https://jcyk.github.io/) (**Tencent AI Lab**, CUHK, ACL 2021 Outstanding Paper Award, 02/2018 - 03/2021)
- Zibo Lin (Tencent Wechat, 08/2019 - 03/2021)
- Zelong Yang (China Aerospace Science and Technology Corporation, TsingHua University, 08/2019 - 03/2021)
- [Haoyu Song](https://songhaoyu.github.io/) (Huawei Topmind, Harbin Institute of Technology, 11/2019 - 03/2021)
- [Xiangru Tang](https://xiangrutang.github.io/) (PhD student at Yale University, 06/2020 - 09/2020)
- Changying Hao (Baidu, 04/2020 - 09/2020)
- [Yixuan Su](https://yxuansu.github.io/) (Cohere, University of Cambridge, 10/2018 - 08/2019, 05/2020 - 07/2021)
- [Jiaxin Pei](https://jiaxin-pei.github.io/) (Assitant Professor at UT Austin, 03/2019 -  08/2019)
- [Zhufeng Pan](https://www.linkedin.com/in/panzhufeng/) (Google Brain, 10/2018 - 09/2019)
- Ziyang Chen (**Tencent AI Lab**, 03/2018 - 09/2018)
- [Lei Wang](https://demoleiwang.github.io/HomePage/) (MirroMind, Singapore Management University, 11/2017 - 03/2018)

## Collaborators
- [Kewei Tu](https://faculty.sist.shanghaitech.edu.cn/faculty/tukw/) (professor and vice dean at ShanghaiTech University)
- [Lingpeng Kong](https://ikekonglp.github.io/) (assistant professor at the University of Hong Kong, Tencent rhinobird cooperation project)
- [Ruihua Song](http://ai.ruc.edu.cn/student/tutorGroup/048f1a24a0174c70912e5f29f145c7db.htm) (associate professor at Renmin University of China, Tencent rhinobird cooperation project)
- [Liang Pang](http://www.bigdatalab.ac.cn/~pangliang/) (assistant professor at Institute of Computing Technology, Chinese Academy of Sciences, Tencent rhinobird cooperation project)
- [Weinan Zhang](http://ir.hit.edu.cn/~wnzhang/) (associate professor at Harbin Institute of Technology, Tencent-HIT joint Lab)

## Life & Hobbies
As the captain of the Tencent Technology and Engineering Group basketball team, I have won one championship and two runners-up in Tencent. Before that, I served as the captain of the CityU post-graduate basketball team and won seven championships in Hong Kong. 

I also served as the Chair of the Fitness Association of Tencent Technology and Engineering Group. 

About ten years ago, I dreamed to be a professional E-sports player (RTS game). Now I am still a top-1000 player in the world in Warcraft III Ladder.
