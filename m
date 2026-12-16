From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: 2026.10.1 -> 2026.12.0
Date: Wed, 16 Dec 2026 09:55:37 +0000
Message-ID: <588477.c7766515589@nixpkgs.nixlore.dev>
In-Reply-To: <588477@nixpkgs.nixlore.dev>
References: <588477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588477#issuecomment-7766515589
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f69e9dd`](https://github.com/Defelo/nixpkgs-review-gha/commit/f69e9dd3a835f490ecfe1c2a41b936d5c637113c))

Command: `nixpkgs-review pr 588477 -a misskey.tests`
Commit: [`7a37c9f2a9baad298258406ada9c20fff416f210`](https://github.com/NixOS/nixpkgs/commit/7a37c9f2a9baad298258406ada9c20fff416f210) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a37c9f2a9baad298258406ada9c20fff416f210..pull/588477/head))
Merge: [`dc59fe247df03cf6dc7b898e63289551bdac1195`](https://github.com/NixOS/nixpkgs/commit/dc59fe247df03cf6dc7b898e63289551bdac1195)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/49766514835/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- misskey.tests.misskey

  :white_check_mark: 1 package built:

- misskey

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- misskey.tests.misskey

  :white_check_mark: 1 package built:

- misskey
