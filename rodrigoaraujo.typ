#import "resume.typ": *

#let name = "Rodrigo Gomes de Araújo"
#let phone = "(+351) 914 574 743"
#let email = "contact@rodrigoaraujo.pt"
#let github = "rodrigoaraujo9"
#let linkedin = "rodrigoaraujo9"
#let personal-site = "rodrigoaraujo.pt"

#show: resume.with(
  top-margin: 0.45in,
  font: "New Computer Modern",
  font-size: 10.3pt,
  personal-info-font-size: 9.2pt,
  author-position: center,
  personal-info-position: center,
  author-name: name,
  phone: phone,
  email: email,
  website: personal-site,
  linkedin-user-id: linkedin,
  github-username: github,
)

#custom-title("Education")[
  #education-heading(
    "Master's",
    "Computer Science",
    "University of Porto (FCUP)",
    datetime(year: 2025, month: 9, day: 11),
    "Present",
    degree-url: "https://sigarra.up.pt/fcup/pt/cur_geral.cur_view?pv_ano_lectivo=2025&pv_curso_id=876&pv_origem=CAND",
    institution-url: "https://www.up.pt/fcup/en/",
  )[]
  #education-heading(
    "Bachelor's",
    "Computer Science and Engineering",
    "University of Porto (FEUP)",
    datetime(year: 2022, month: 9, day: 11),
    datetime(year: 2025, month: 7, day: 11),
    degree-url: "https://sigarra.up.pt/feup/pt/cur_geral.cur_view?pv_curso_id=22841",
    institution-url: "https://www.up.pt/feup/en/",
  )[]
]

#custom-title("Research")[
  #work-heading(
    "CaST (Cryptographically-aware Session Types)",
    "Master's Thesis",
    "",
    datetime(year: 2026, month: 7, day: 10),
    "Present",
    inline: true,
  )[
    - Extending session types to track *cryptographic resource usage*, rejecting protocol misuse at compile-time.
    - Formalizing the extension with a *soundness proof* and integrating it into the #link("https://freest-lang.github.io/")[FreeST] #link("https://github.com/freest-lang")[compiler] (Haskell).
    - Researching applications in threshold cryptography and hash-based signatures.
    // - Built a *Kademlia DHT in FreeST* and a syntax highlighting extension for the Zed editor.
  ]
]

#custom-title("Projects")[

  /* Startup */

  #project-heading(
    "Murph",
    project-url: "https://murph.build",
    course: "Co-founder & Lead",
    stack: "Rust, TypeScript, Astro, gRPC, IPLD, DAG-CBOR",
  )[
    // - Co-founded a *3-person startup* and wrote most of the codebase as lead engineer and architect.
    - Built a version control, project management and CI platform with real-time updates in VSCode.
    - Used typestate so a change can only reach main after passing verification and human review.
    - Designed signed approvals, tiered authority for agents and humans and a tamper-evident history.
    - Built a Git layer with compare-and-swap writes, so agents and verification run in parallel worktrees.
    - Made persistence crash-safe with Git history and an atomic checkpoint, keeping only active state in memory.
    - Built an external witness that blocks servers from continuing with outdated or conflicting project history.
  ]

  /* Blockchain */

  #project-heading(
    "PoW Blockchain for Decentralized Auctions",
    project-url: "https://github.com/rodrigoaraujo9/blocktion",
    course: "Data Systems Security",
    grade: "19/20",
    stack: "Rust, Tokio, libp2p",
  )[
    - Researched Bitcoin, Ethereum and churn and attack mitigation literature to guide network and consensus design.
    - Built a network overlay for peer discovery on top of *Kademlia* (Ethereum's discovery layer).
    - Designed a *Proof-of-Work blockchain* with BLAKE2b, Ed25519, Merkle trees and longest-chain consensus.
    - Created an auction client that uses the chain as a public ledger for recording and verifying bids.
    - Simulated bootstrap, honest and malicious nodes in Docker to study adversarial behaviour.
  ]

  /* Distributed Systems */

  #project-heading(
    "Distributed Protocols",
    course: "Distributed Systems",
    grade: "19/20",
    stack: "Rust, Tokio, Tonic",
  )[
    - #link("https://github.com/rodrigoaraujo9/tom-rs")[*Totally ordered multicast*] with Lamport clocks, hardened against reused, backdated and far-future timestamps.
    - #link("https://github.com/rodrigoaraujo9/ring-tonic")[*Token-ring mutual exclusion*] with failure detection and automatic ring healing.
    - #link("https://github.com/rodrigoaraujo9/monkey2monkey")[*Push-pull gossip*] with exponential anti-entropy for state convergence.
  ]

  /* Embedded Systems */

  // #project-heading(
  //   "Real-Time Distributed Synthesizer",
  //   project-url: "https://github.com/rodrigoaraujo9/synth-c",
  //   course: "Embedded Systems",
  //   grade: "19/20",
  //   stack: "C, miniaudio, Arduino, Raspberry Pi",
  // )[
  //   - Built a synthesizer from an *Arduino controller*, a C audio engine on a *Raspberry Pi* and an Android app.
  //   - Made the audio engine *lock-free* with atomics and ring buffers, so the controls apply in real time.
  //   - Processed sound through a *node chain* of waves, ADSR, LFO and filters, with polyphony.
  //   - Sent the controls over serial with a *checksum* and streamed the audio to Android over *UDP*.
  // ]

  /* Website */

  // #project-heading(
  //   "Personal Website",
  //   project-url: "https://rodrigoaraujo.pt",
  //   course: "Personal Project",
  //   stack: "Rust, Dioxus, Cloudflare Tunnel",
  // )[
  //   - Self-hosted my *Dioxus* (Rust) website on a home server with no inbound ports open.
  // ]

  /* Language Implementation */

  #project-heading(
    "Language Implementation",
    course: "Implementation of Programming Languages",
    grade: "18/20",
    stack: "C, Haskell",
  )[
    - #link("https://github.com/rodrigoaraujo9/garbage-collector")[*Garbage collectors*] in C for binary trees: mark-and-sweep, mark-and-compact and copying.
    - #link("https://github.com/rodrigoaraujo9/lambda-calculus")[*λ-calculus interpreters*] in Haskell using substitution, closures and continuation-passing style.
    - Built a lexer, parser and compilers to SECD instructions and Extended SKI for a G-Machine prototype.
  ]

  /* Databases */

  //   #project-heading(
  //     "Portuguese Elections Data Platform",
  //     project-url: "https://github.com/rodrigoaraujo9/portuguese-elections",
  //     course: "Advanced Topics in Databases",
  //     grade: "18/20",
  //     stack: "PostgreSQL, Python, OCaml",
  //   )[
  //     - Built an *ETL pipeline* normalizing 8 elections, reconciled against official totals and *D'Hondt* recomputed in SQL.
  //     - Designed a *star-schema warehouse* with cube/rollup, window functions and drill-down to 3,000+ parishes.
  //     - Served vote-swing analytics and PostGIS maps through an *OCaml* API to a Bonsai UI.
  // ]

  /* Personal */

  // #project-heading(
  //   "Mugen (Terminal Modular Synthesizer)",
  //   project-url: "https://github.com/rodrigoaraujo9/mugen",
  //   course: "Personal Project",
  //   stack: "Rust, Tokio, rodio, Ratatui, SQLite",
  // )[
  //   - Built a *real-time polyphonic synthesizer* with a modular patch design, ADSR, LFOs and a low-pass filter.
  //   - Built each note's audio chain on demand, so parameters update *live*; presets are stored in SQLite.
  //   // - Built a *real-time polyphonic synthesizer*, played live from the keyboard with a terminal UI.
  //   // - Designed a *modular patch architecture* with swappable generators, ADSR envelopes, LFOs and a low-pass filter.
  //   // - Built each note's audio chain on demand, so parameters update *live* without rebuilding the sound.
  //   // - Added *presets* organized by category and stored in SQLite, with a browser inside the UI.
  // ]

  /* Java */

  // #project-heading(
  //   "Concurrent Chat Server",
  //   project-url: "https://github.com/rodrigoaraujo9/parallel-systems-and-concurrent-chat/tree/main/assign2",
  //   course: "Parallel and Distributed Systems",
  //   grade: "18/20",
  //   stack: "Java",
  // )[
  //   - Built a multi-threaded chat server in Java, handling each client on a *virtual thread*.
  //   - Prevented *race conditions* with a global read-write lock plus dedicated locks for heartbeats and acks.
  //   - Detected stale clients with *heartbeats* and tracked message *acknowledgments* with timeouts.
  //   - Added an *LLM bot* (Ollama) to chat rooms, answering on separate threads so chat never blocks.
  //   - Secured login with *PBKDF2* hashing, session tokens and IP-based *rate limiting*.
  // ]

  /* AI */

  // #project-heading(
  //   "UFC Fight Outcome Prediction",
  //   project-url: "https://github.com/rodrigoaraujo9/ufc-fight-outcome-predictor",
  //   course: "Artificial Intelligence",
  //   grade: "20/20",
  //   stack: "Python, scikit-learn, Streamlit",
  // )[
  //   - Built a *probabilistic classifier* for fight outcomes on 30+ engineered features, with feature selection.
  //   - Benchmarked 5 models with cross-validation and overfitting gates, merging survivors into a *voting ensemble*.
  // ]

  // TODO: missing hospital scheduler
]

#custom-title("Experience")[

  /* Work */

  #work-heading(
    "Euronext",
    "AI DevOps Trainee",
    "",
    datetime(year: 2026, month: 11, day: 16),
    "Present",
    inline: true,
  )[
    - Building *AI agents* that autonomously perform DevOps tasks, integrated via *REST APIs and MCP servers*.
    - Maintaining *pipelines and platform infrastructure* serving company-wide data products and AI workloads.
    // - Monitoring, testing and troubleshooting *AI solutions in production*.
  ]
]

#custom-title("Achievements and Awards")[
  #certification-heading(
    "Top 10 of 130 Startups, Fall 2026 Academia Cohort with Murph",
    datetime(year: 2026, month: 10, day: 28),
    stack: ("Unicorn Factory Lisboa", "https://unicornfactorylisboa.com/"),
  )[]

  #certification-heading(
    [#link(
      "https://github.com/rodrigoaraujo9/sisyphus-retrojam-2025",
    )[2nd Place, IEEE RetroJam 2025 (48-hour game in Rust)]],
    datetime(year: 2025, month: 10, day: 1),
    stack: ("IEEE UP Student Branch", "https://ieee.fe.up.pt/"),
  )[]

  #certification-heading(
    [#link("https://robotica2016.ipb.pt/indexpt.html")[1st Place in the National Robotics Championship]]
      + ", "
      + [#link("https://2016.robocup.org/web/index-2.html")[RoboCup 2016 Participant]],
    datetime(year: 2016, month: 5, day: 1),
    stack: ("UPB", "https://unipb.pt/pt"),
  )[]

  // #certification-heading(
  //   "4th Place Nationally in Canguru Matemático (27,505 participants)",
  //   datetime(year: 2016, month: 3, day: 1),
  //   stack: ("Canguru Matemático sem Fronteiras", "https://canguru.mat.uc.pt/"),
  // )[]
]

#custom-title("Technical Skills")[
  #skills()[
    - *Languages:* Rust, C/C++, Haskell, OCaml, Java, Python, SQL
    - *Distributed Systems & Cryptography:* Tokio, libp2p, Kademlia, gRPC, gitoxide, Ed25519, BLAKE2b, Merkle Trees
    - *Data & Infrastructure:* PostgreSQL, PostGIS, FastAPI, Docker, Terraform, Git, UNIX/Linux
    - *Web:* React, Dioxus, Bonsai, Dream, HTML5, CSS
    - *Spoken Languages:* Portuguese (Native), English (Fluent), Spanish (Intermediate)
  ]
]
