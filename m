From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixVersions.nix_2_34: drop
Date: Sat, 02 Jan 2027 13:17:42 +0000
Message-ID: <609506.c8307728385@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506#issuecomment-8307728385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609506`
Commit: `2d6f141b8d60439ee346b0021bdd2b4eaeb1dc23`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nix-scheduler-hook

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- nix-plugins
- nixVersions.nix_2_34

  ✅ 13 packages built:

- attic-server
- attic-client
- haskellPackages.cachix
- cachix
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- devenv
- omnix
- haskellPackages.hercules-ci-cli
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- haskellPackages.hercules-ci-agent
- hci
- hercules-ci-agent

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nix-scheduler-hook

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- nix-plugins
- nixVersions.nix_2_34

  ✅ 13 packages built:

- attic-server
- attic-client
- cachix
- devenv
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cli
- hercules-ci-agent
- omnix
- hci
- tests.haskell.cabalSdist.hercules-ci-cnix-store

---
### `aarch64-darwin`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- nix-plugins
- nixVersions.nix_2_34

  ❌ 12 packages failed to build:

- attic-client
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-expr
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- haskellPackages.cachix
- cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- omnix
- hci
- hercules-ci-agent
- devenv

  ✅ 1 package built:

- attic-server
