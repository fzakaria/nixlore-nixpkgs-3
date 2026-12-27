From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: enable Wayland support by default on Linux
Date: Sun, 27 Dec 2026 19:28:27 +0000
Message-ID: <607695.c8128591961@nixpkgs.nixlore.dev>
In-Reply-To: <607695@nixpkgs.nixlore.dev>
References: <607695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607695#issuecomment-8128591961
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607695`
Commit: [`747de2e25e684716c50c4cecc171b14c3a2d086b`](https://github.com/NixOS/nixpkgs/commit/747de2e25e684716c50c4cecc171b14c3a2d086b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/747de2e25e684716c50c4cecc171b14c3a2d086b..pull/607695/head))
Merge: [`4467dcf02f79f521723cdc325390b06dd8e2fc3e`](https://github.com/NixOS/nixpkgs/commit/4467dcf02f79f521723cdc325390b06dd8e2fc3e)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/52158980608/attempts/1

---
### `x86_64-linux`
:white_check_mark: 11 packages built:

- git-credential-manager
- pass-nodmenu
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- python314Packages.bundlewrap-pass
- python314Packages.keyring-pass
- qtpass
- tessen
- tmuxPlugins.pass
- backintime (backintime-qt)

---
### `aarch64-linux`
:x: 1 package failed to build:

- passExtensions.pass-audit
:white_check_mark: 10 packages built:

- git-credential-manager
- pass-nodmenu
- passExtensions.pass-import
- passff-host
- python314Packages.bundlewrap-pass
- python314Packages.keyring-pass
- qtpass
- tessen
- tmuxPlugins.pass
- backintime (backintime-qt)
