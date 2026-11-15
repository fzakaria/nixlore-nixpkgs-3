From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: 2026.10.1 -> 2026.12.0
Date: Sun, 15 Nov 2026 13:17:35 +0000
Message-ID: <588477.c6894897504@nixpkgs.nixlore.dev>
In-Reply-To: <588477@nixpkgs.nixlore.dev>
References: <588477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588477#issuecomment-6894897504
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115131735.NA_CF2P58FENjMX3YbsElFKnmStLbs_K6whNNdmsmBE@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 588477 -a misskey.tests`
Commit: [`3d3d75b9646109119d57fd7434170ef4d4d5747c`](https://github.com/NixOS/nixpkgs/commit/3d3d75b9646109119d57fd7434170ef4d4d5747c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d3d75b9646109119d57fd7434170ef4d4d5747c..pull/588477/head))
Merge: [`08d11f15db614273f5bab9bcd0d89674efeea23d`](https://github.com/NixOS/nixpkgs/commit/08d11f15db614273f5bab9bcd0d89674efeea23d)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/43717283638/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- misskey
- misskey.tests.misskey

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- misskey.tests.misskey

  :white_check_mark: 1 package built:

- misskey
