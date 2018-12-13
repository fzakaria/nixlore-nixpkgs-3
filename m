From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.modular-arithmetic: disable tests
Date: Thu, 13 Dec 2018 15:51:26 +0000
Message-ID: <51948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51948
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because tests require a very old Glob (0.7.*) and fail the build.

Reported upstream at https://github.com/TikhonJelvis/modular-arithmetic/issues/12

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51948
base-commit: 3d4cb55b718cfab054e86e864c90220d040d1935
