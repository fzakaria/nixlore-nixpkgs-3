From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq-core: 9.3.0 -> 9.3.1
Date: Wed, 16 Dec 2026 08:16:34 +0000
Message-ID: <602717.c7763834071@nixpkgs.nixlore.dev>
In-Reply-To: <602717@nixpkgs.nixlore.dev>
References: <602717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602717#issuecomment-7763834071
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 602717`
Commit: [`9793335e2cc4ffe3c576bf37ab6d40b8147918e3`](https://github.com/NixOS/nixpkgs/commit/9793335e2cc4ffe3c576bf37ab6d40b8147918e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9793335e2cc4ffe3c576bf37ab6d40b8147918e3..pull/602717/head))
Merge: [`03b15768b10da7c92f59864deace231001116007`](https://github.com/NixOS/nixpkgs/commit/03b15768b10da7c92f59864deace231001116007)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/49735884989/attempts/1

---
### `x86_64-linux`
:white_check_mark: 66 packages built:

- rocq-core (rocq-core_9_3, rocqPackages.rocq-core)
- rocqPackages.Cheerios
- rocqPackages.InfSeqExt
- rocqPackages.LibHyps
- rocqPackages.Ordinal
- rocqPackages.StructTact
- rocqPackages.actris
- rocqPackages.autosubst
- rocqPackages.bignums
- rocqPackages.ceres
- rocqPackages.coq
- rocqPackages.coq-elpi (rocqPackages.rocq-elpi)
- rocqPackages.coq-record-update
- rocqPackages.ExtLib
- rocqPackages.coquelicot
- rocqPackages.coqutil
- rocqPackages.corn
- rocqPackages.deriving
- rocqPackages.equations
- rocqPackages.extructures
- rocqPackages.coqeal
- rocqPackages.fourcolor
- rocqPackages.gaia
- rocqPackages.hierarchy-builder
- rocqPackages.flocq
- rocqPackages.iris
- rocqPackages.math-classes
- rocqPackages.mathcomp
- rocqPackages.mathcomp-algebra
- rocqPackages.mathcomp-analysis
- rocqPackages.mathcomp-analysis-stdlib
- rocqPackages.mathcomp-bigenough
- rocqPackages.mathcomp-boot
- rocqPackages.mathcomp-character (rocqPackages.mathcomp-group-representation)
- rocqPackages.mathcomp-classical
- rocqPackages.mathcomp-experimental-reals
- rocqPackages.mathcomp-field
- rocqPackages.mathcomp-fingroup (rocqPackages.mathcomp-finite-group)
- rocqPackages.mathcomp-finmap
- coq-kernel
- rocqPackages.mathcomp-order
- rocqPackages.mathcomp-real-closed
- rocqPackages.mathcomp-reals
- rocqPackages.mathcomp-reals-stdlib
- rocqPackages.mathcomp-solvable
- rocqPackages.ssreflect (rocqPackages.mathcomp-ssreflect)
- rocqPackages.mathcomp-tarjan
- rocqPackages.mathcomp-word
- rocqPackages.mathcomp-zify
- rocqPackages.micromega-plugin
- rocqPackages.multinomials
- rocqPackages.odd-order
- rocqPackages.paco
- rocqPackages.parseque
- rocqPackages.read-file
- rocqPackages.relation-algebra
- rocqPackages.interval
- rocqPackages.mathcomp-infotheo
- rocqPackages.rocqide-server
- rocqPackages.stdlib
- rocqPackages.stdpp
- rocqPackages.rocqide
- rocqPackages.vst-ora
- satallax
- rocqPackages.rocqnavi
- rocqPackages.vsrocq-language-server

---
### `aarch64-linux`
:white_check_mark: 66 packages built:

- rocq-core (rocq-core_9_3, rocqPackages.rocq-core)
- rocqPackages.ExtLib
- rocqPackages.InfSeqExt
- rocqPackages.LibHyps
- rocqPackages.Ordinal
- rocqPackages.StructTact
- rocqPackages.Cheerios
- rocqPackages.actris
- rocqPackages.bignums
- rocqPackages.ceres
- rocqPackages.coq
- rocqPackages.coq-elpi (rocqPackages.rocq-elpi)
- rocqPackages.coq-record-update
- rocqPackages.coqeal
- rocqPackages.coquelicot
- rocqPackages.coqutil
- rocqPackages.corn
- rocqPackages.deriving
- rocqPackages.equations
- rocqPackages.extructures
- rocqPackages.flocq
- rocqPackages.fourcolor
- rocqPackages.gaia
- rocqPackages.hierarchy-builder
- coq-kernel
- rocqPackages.autosubst
- rocqPackages.iris
- rocqPackages.math-classes
- rocqPackages.mathcomp-algebra
- rocqPackages.mathcomp-analysis
- rocqPackages.mathcomp-analysis-stdlib
- rocqPackages.mathcomp-bigenough
- rocqPackages.mathcomp-boot
- rocqPackages.mathcomp
- rocqPackages.mathcomp-character (rocqPackages.mathcomp-group-representation)
- rocqPackages.mathcomp-classical
- rocqPackages.mathcomp-experimental-reals
- rocqPackages.mathcomp-field
- rocqPackages.mathcomp-fingroup (rocqPackages.mathcomp-finite-group)
- rocqPackages.mathcomp-finmap
- rocqPackages.mathcomp-order
- rocqPackages.mathcomp-real-closed
- rocqPackages.mathcomp-reals
- rocqPackages.mathcomp-reals-stdlib
- rocqPackages.mathcomp-solvable
- rocqPackages.ssreflect (rocqPackages.mathcomp-ssreflect)
- rocqPackages.mathcomp-tarjan
- rocqPackages.mathcomp-word
- rocqPackages.mathcomp-zify
- rocqPackages.micromega-plugin
- rocqPackages.multinomials
- rocqPackages.odd-order
- rocqPackages.paco
- rocqPackages.parseque
- rocqPackages.read-file
- rocqPackages.relation-algebra
- rocqPackages.interval
- rocqPackages.mathcomp-infotheo
- rocqPackages.rocqnavi
- rocqPackages.stdlib
- rocqPackages.stdpp
- rocqPackages.rocqide-server
- rocqPackages.vst-ora
- satallax
- rocqPackages.vsrocq-language-server
- rocqPackages.rocqide

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- rocqPackages.coquelicot
- rocqPackages.flocq
- rocqPackages.interval
- rocqPackages.mathcomp-infotheo
:white_check_mark: 62 packages built:

- coq-kernel
- rocq-core (rocq-core_9_3, rocqPackages.rocq-core)
- rocqPackages.Cheerios
- rocqPackages.ExtLib
- rocqPackages.InfSeqExt
- rocqPackages.LibHyps
- rocqPackages.Ordinal
- rocqPackages.StructTact
- rocqPackages.actris
- rocqPackages.autosubst
- rocqPackages.bignums
- rocqPackages.ceres
- rocqPackages.coq
- rocqPackages.coq-elpi (rocqPackages.rocq-elpi)
- rocqPackages.coq-record-update
- rocqPackages.coqeal
- rocqPackages.coqutil
- rocqPackages.corn
- rocqPackages.deriving
- rocqPackages.equations
- rocqPackages.extructures
- rocqPackages.fourcolor
- rocqPackages.gaia
- rocqPackages.hierarchy-builder
- rocqPackages.iris
- rocqPackages.math-classes
- rocqPackages.mathcomp
- rocqPackages.mathcomp-algebra
- rocqPackages.mathcomp-analysis
- rocqPackages.mathcomp-analysis-stdlib
- rocqPackages.mathcomp-bigenough
- rocqPackages.mathcomp-boot
- rocqPackages.mathcomp-character (rocqPackages.mathcomp-group-representation)
- rocqPackages.mathcomp-classical
- rocqPackages.mathcomp-experimental-reals
- rocqPackages.mathcomp-field
- rocqPackages.mathcomp-fingroup (rocqPackages.mathcomp-finite-group)
- rocqPackages.mathcomp-finmap
- rocqPackages.mathcomp-order
- rocqPackages.mathcomp-real-closed
- rocqPackages.mathcomp-reals
- rocqPackages.mathcomp-reals-stdlib
- rocqPackages.mathcomp-solvable
- rocqPackages.ssreflect (rocqPackages.mathcomp-ssreflect)
- rocqPackages.mathcomp-tarjan
- rocqPackages.mathcomp-word
- rocqPackages.mathcomp-zify
- rocqPackages.micromega-plugin
- rocqPackages.multinomials
- rocqPackages.odd-order
- rocqPackages.paco
- rocqPackages.parseque
- rocqPackages.read-file
- rocqPackages.relation-algebra
- rocqPackages.rocqide
- rocqPackages.rocqide-server
- rocqPackages.rocqnavi
- rocqPackages.stdlib
- rocqPackages.stdpp
- rocqPackages.vsrocq-language-server
- rocqPackages.vst-ora
- satallax
