From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrateTests: Fix link order test on darwin
Date: Sat, 28 Mar 2020 19:52:18 +0000
Message-ID: <83616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83616
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes the tests on Darwin that I broke by merging #83379
cc @kolloch

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS (does that have a sandbox?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83616
base-commit: 1b5e196f3f4d119ee96e4842b4545b3b3c3f9db0
