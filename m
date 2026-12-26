From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.corefreq: 2.1.2 -> 2.1.7
Date: Sat, 26 Dec 2026 17:02:50 +0000
Message-ID: <553538.c8098479772@nixpkgs.nixlore.dev>
In-Reply-To: <553538@nixpkgs.nixlore.dev>
References: <553538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553538#issuecomment-8098479772
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 553538`
Commit: [`59bdb472e9d039f1f1fcde12507a10a8de019ca2`](https://github.com/NixOS/nixpkgs/commit/59bdb472e9d039f1f1fcde12507a10a8de019ca2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59bdb472e9d039f1f1fcde12507a10a8de019ca2..pull/553538/head))
Merge: [`e3a73f28d45e7b24b96f8005b91acd5d05b2b408`](https://github.com/NixOS/nixpkgs/commit/e3a73f28d45e7b24b96f8005b91acd5d05b2b408)

Triggered by @keenanweaver (37268985)
Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/51978985758/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- linuxKernel.packages.linux_6_6.corefreq
:white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.corefreq
- linuxPackages.corefreq (linuxKernel.packages.linux_6_18.corefreq)
- linuxKernel.packages.linux_7_3.corefreq
- linuxKernel.packages.linux_6_12.corefreq
- linuxPackages_xanmod_stable.corefreq (linuxKernel.packages.linux_xanmod_latest.corefreq, linuxPackages_xanmod_latest.corefreq)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)
- linuxPackages_xanmod.corefreq (linuxKernel.packages.linux_xanmod.corefreq)
- linuxPackages_latest.corefreq

---
### `aarch64-linux`
:x: 1 package failed to build:

- linuxKernel.packages.linux_6_6.corefreq
:white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_12.corefreq
- linuxPackages.corefreq (linuxKernel.packages.linux_6_18.corefreq)
- linuxKernel.packages.linux_7_3.corefreq
- linuxPackages_latest.corefreq
- linuxKernel.packages.linux_6_1.corefreq
