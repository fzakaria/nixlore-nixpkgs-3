From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeswitch: 1.11.1 -> 1.11.5, sofia_sip: 1.13.17 -> 1.13.20, spandsp3: 3.0.0 -> 3.1.1
Date: Fri, 18 Dec 2026 03:47:41 +0000
Message-ID: <595060.c7829486149@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060#issuecomment-7829486149
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595060`
Commit: [`1e9f138f395c8cf7b37e47b0e53bb1c1b3e0e3d8`](https://github.com/NixOS/nixpkgs/commit/1e9f138f395c8cf7b37e47b0e53bb1c1b3e0e3d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e9f138f395c8cf7b37e47b0e53bb1c1b3e0e3d8..pull/595060/head))
Merge: [`8620fd83787b380f5bbabceeac86a0bbf87277ab`](https://github.com/NixOS/nixpkgs/commit/8620fd83787b380f5bbabceeac86a0bbf87277ab)

Triggered by @ZackaryLoevseth (307867630)
Logs: https://github.com/ZackaryLoevseth/nixpkgs-review-gha/actions/runs/50215021976/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- ghost
- python313Packages.pex-entysec
- calls
- python314Packages.pex-entysec
:white_check_mark: 27 packages built:

- airgorah
- baresip
- compactor
- dbmonster
- freeswitch
- hfinger
- janus-gateway
- osmo-sip-connector
- ostinato
- python313Packages.manuf
- python313Packages.pyshark
- python313Packages.python-roborock
- python313Packages.ustreamer
- python314Packages.manuf
- python314Packages.pyshark
- python314Packages.python-roborock
- ustreamer (python314Packages.ustreamer)
- python313Packages.dissect-cobaltstrike
- sofia_sip
- spandsp3
- qtwirediff
- python314Packages.dissect-cobaltstrike
- tshark (wireshark-cli)
- termshark
- wireshark
- wifite2
- tests.home-assistant-components.roborock

---
### `aarch64-linux`
:x: 4 packages failed to build:

- ghost
- python313Packages.pex-entysec
- python314Packages.pex-entysec
- calls
:white_check_mark: 27 packages built:

- baresip
- airgorah
- compactor
- freeswitch
- dbmonster
- hfinger
- janus-gateway
- osmo-sip-connector
- ostinato
- python313Packages.manuf
- python313Packages.pyshark
- python313Packages.python-roborock
- python313Packages.ustreamer
- python314Packages.dissect-cobaltstrike
- python314Packages.manuf
- python314Packages.pyshark
- ustreamer (python314Packages.ustreamer)
- qtwirediff
- sofia_sip
- spandsp3
- termshark
- python314Packages.python-roborock
- tshark (wireshark-cli)
- wifite2
- wireshark
- python313Packages.dissect-cobaltstrike
- tests.home-assistant-components.roborock

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- python313Packages.dissect-cobaltstrike
- python313Packages.pyshark
- python313Packages.python-roborock
- python314Packages.dissect-cobaltstrike
- python314Packages.pyshark
- python314Packages.python-roborock
:white_check_mark: 5 packages built:

- hfinger
- spandsp3
- termshark
- tshark (wireshark-cli)
- wireshark
