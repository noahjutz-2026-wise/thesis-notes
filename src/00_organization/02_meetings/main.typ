= Vorstellungsgespräch (Weiß-1 2026-06-15)

Hintergrundinformationen
- Arbeite bei Sappz an CyberRunner inbetriebnahme

Arbeit
- Richtlinien Fak./Lehrstuhl/Prof

Thema
- Zu ambitioniert?
- Must haves / nice to haves

Betreuung
- Meeting Turnus
- Mathe kenntnisse Erwartungen

Bewertung
- Zwingendes LaTeX template? Typst?
- Bewertungskriterien

Organisatorisches
- Prof. Ehrnsperger als Erstbetreuer oder externer
- Nächste Schritte

---

Notizen
- RL an introduction richard s sutton andrew g
- alphapos(?) citation style
- faq dokument

= Kickoff (Weiß-2 2026-09-23)

*Aktueller Stand*
- Anfang BA 2026-09-23
- Ziel des Meetings: Erste Schritte planen

*Bisherige Vorbereitung*
- BartoSutton: Kapitel 1-7 gelesen
- Paper über Dreamer, ML-Agents, CyberRunner gelesen
- Papers gesammelt (Tabelle zeigen)
- mit DreamerV3 Flappy Bird gelernt
- Tools: Ray, JAX, PyTorch, NVIDIA-ctk, WandB, CyberRunner (ROS2), Gymnasium

*Time Plan*
- [-] Show time plan
- [x] Next meeting: 2026-10-07 afternoon
- [x] 10-01: Baseline
  - #text(gray)[Szenario 1: CR works fully]
  - #highlight[Szenario 2: CR works partially]
    - Lösung: Teilweise funktionalität als Baseline verwenden
  - #text(gray)[Szenario 3: CR doesn't work; Solution: Use CR-Paper as baseline]
  - #text(gray)[Szenario 4: DreamerV3 doesn't work; Solution: Use PPO]
- [x] 11-01: Sim2Real
  - Transfer:
    - ML-Agents with Ray DreamerV3
    - CR with Ray DreamerV3
    - Unify observations and actions
  - Collect Data: Sim & Real, metrics, obs, rewards, images
  - #text(gray)[Stochastic latency]
    - Test if necessary
    - #strike[reimplement CR? (Consistent Framerate, modular)]
- [x] 11-21: Optimize
  - Domain Randomization
  - Don't focus on exact physical simulation
- 12-23: Write

*Priorities* \
- [x] Show time plan: realistic?
- *No* CR rewrite
- Immediate P1: Gather data, train

*Questions about writing*
- [x] Show thesis outline
  - RE not necessary
  - RL before CR
- [x] Show literature
  - Enough read
  - Don't go too deep into latency
- [-] Experiments: WandB, DVC
- [x] Write thesis in english? Yes

= Baselines (Weiß-3 2026-10-12)

- [x] Check Thesis
  - [x] Content: What's missing, unnecessary, inaccurate? \
    All good; Safety defined as functional safety
  - [x] Structure & wording: What's out of place? \
    All good
- [x] Hardware issues
  - Could be fixed but takes time & doesn't give me anything to write about
  - Est. time: 1d-2d
  - Meeting today w/ Ehrnsperger
- [x] Architecture:
  - [x] inversion of control
  - [x] ray API stack
  - [-] pipelines, containerization
- [-] Prototype:
  - [-] ML-Agents

= Masterseminar (Stefan Karmainski 2026-10-12)

- IsaacSim: 12ms control loop
- RL Framework: ??RL

= Studierendenmeeting (Ehrnsperger-1 2026-10-12)

- [-] Thesis
- [x] Hardware issues
- [-] New desk
- [/] SHK Job: go ahead?

= Studierendenmeeting (Ehrnsperger-2 2026-10-19)

- [x] Presentation

= Hardware (Weiß-4 2026-10-25)

- [x] Hardware Setup

= Results (Weiß-5 2026-11-25)

- [x] Blocker
  - [x] Sim training not converging -- can skip?
  - [x] Sysid not working -- can skip?
    - if not done, simply state partial progress
- [/] Scientific approach
  - [x] OFAT okay?
    - yes
  - [/] No Comparability with CR & Baseline at 0% -- how to compare?
    - rewrite RQ
- [x] Progress update
  - [x] Rewrote CR
  - [x] Compared different rew/obs methods
  - [x] MJLab GPU Training
- [x] Priorities
  - [x] *1* MuJoCo Convergence
  - [x] *2* Real backend CV Pipeline
  - [x] System Identification
  - [x] Unity evaluation
- [x] Thesis Annotations
  - [x] #rect(width: 100%)[
      2.1:

      Mine (old):
      $ p(tau) = p(s_0) product_(t=0)^oo pi(a_t|s_t) p(s_(t+1), r_(t+1) | s_t, a_t) $

      B.S. (5.3):

      $ & Pr(A_t, S_(t+1), A_(t+1), ..., S_T | S_t, A_(t:T-1) ~ pi) \
      & = pi(A_t | S_t) p(S_(t+1) | S_t, A_t) pi(A_(t+1)|S_(t+1)) ... p(S_T|S_(T-1), A_(T-1) \
      & = product_(k=t)^(T-1) pi(A_k | S_k) p(S_(k+1) | S_k, A_k) $
    ]
  - [x] 2.1: "sampling the current policy"?
    - explicitly state that "estimate" refers to $Q$, $V$
- [x] submission
  - [x] sufficient to print at oth?
    - yes. plastic binder enough. 2 copies + usb stick. try exam office first, then prof. weiß.

= Final changes (Weiß-6 2026-12-16)

- [ ] Progress update
  - [ ] Created simple ball-on-plane environment with PID Controller
  - [ ] Trained for 300K iterations
  - [ ] Reading "Feedback systems: an introduction for scientists and engineers"
  - [ ] Reading "Rigid Body Dynamics Algorithms"
  - [ ] Reading "Modern Robotics: Mechanics, Planning, and Control"
- [ ] Blocker
  - [ ] MuJoCo Unstable: Don't know enough about physics / simulator
    - [ ] Literature Recommendation for ball-on-plate dynamics
  - [ ] RSL-RL PPO Diverges: Don't know enough about PPO
- [ ] Other
  - [ ] Todo: Delete DreamerV3 Section (irrelevant & I don't understand it)
  - [ ] Restructure unfinished stuff?
- [ ] Results !
  - [ ] New RQ? (now: How well can you train this env in sim?)
  - [ ] No baselines -- okay?
- [ ] Thesis Annotations
  - [ ] Hervorheben: *bold*?
  - [ ] read successive changes: analyze results for different configurations
- [ ] Antrag auf Verlängerung 7 Tage $->$ 30.12.
- [ ] Bachelorseminar
  - [ ] Date: before 4.1.27 or Feb/Mar/Later
  - [ ] English or German
- [ ] Noteneinsicht
