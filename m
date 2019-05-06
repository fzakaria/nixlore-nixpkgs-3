From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.imread: 0.6 -> 0.7.0
Date: Mon, 06 May 2019 04:14:07 +0000
Message-ID: <61033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61033
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly trivial update of version and hashes, but also explicitly use the
right dependencies

###### Motivation for this change

Updates imread to latest version.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
      - [x] other Linux distributions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61033
base-commit: a71d9bf5af59a736b3cd345d2042baca46feb1b9
