From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dnscrypt-proxy: 2.1.20 -> 2.1.22
Date: Mon, 21 Dec 2026 02:21:18 +0000
Message-ID: <593341.c7899504594@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341#issuecomment-7899504594
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d49f4ae`](https://github.com/Defelo/nixpkgs-review-gha/commit/d49f4ae44b34ba16ee23755e6a88da67478d5c38))

Command: `nixpkgs-review pr 593341`
Commit: [`16f525f7a24f633fb315417723681069d3edb8aa`](https://github.com/NixOS/nixpkgs/commit/16f525f7a24f633fb315417723681069d3edb8aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16f525f7a24f633fb315417723681069d3edb8aa..pull/593341/head))
Merge: [`b7e6e15d8e697932a8f3e1d74e1bb42620bb7398`](https://github.com/NixOS/nixpkgs/commit/b7e6e15d8e697932a8f3e1d74e1bb42620bb7398)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/50712964528/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- dnscrypt-proxy
- ivpn-service
- ivpn-ui

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- dnscrypt-proxy
- ivpn-service

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dnscrypt-proxy
