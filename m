From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.180.0 -> 1.190.0
Date: Fri, 25 Dec 2026 20:37:03 +0000
Message-ID: <607363.c8075881520@nixpkgs.nixlore.dev>
In-Reply-To: <607363@nixpkgs.nixlore.dev>
References: <607363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607363#issuecomment-8075881520
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e4ebe7d`](https://github.com/Defelo/nixpkgs-review-gha/commit/e4ebe7db59ee3e7a08e472dac159e4f29e7ea7ed))

Command: `nixpkgs-review pr 607363`
Commit: [`5cc89d2d2a1c6496fb94fe02fa53546a57e9a452`](https://github.com/NixOS/nixpkgs/commit/5cc89d2d2a1c6496fb94fe02fa53546a57e9a452) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cc89d2d2a1c6496fb94fe02fa53546a57e9a452..pull/607363/head))
Merge: [`cee71d6ce871e9b2959d3a1b2cbecad683654fe7`](https://github.com/NixOS/nixpkgs/commit/cee71d6ce871e9b2959d3a1b2cbecad683654fe7)

Logs: https://github.com/caverav/nixpkgs-review-gha/actions/runs/51842551454/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- semgrep-core
- semgrep
- route-detect

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- semgrep-core
- semgrep
- route-detect

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- route-detect
- semgrep

  :white_check_mark: 1 package built:

- semgrep-core

---
### `x86_64-darwin`
:warning: *Not run: the job did not produce a report (cancelled or failed before it started).*
