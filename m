From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] all-packages: add static exe alias for haskell 'shake' package
Date: Wed, 17 Jul 2019 21:26:51 +0000
Message-ID: <65005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65005
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This executable exposes a `ninja`-compatible build system named `shake`, which is useful in its own right for people who use tools like CMake, etc.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65005
base-commit: 6399cdbe9ceb0bdd770ae85b378bcfc9ef3e38cf
