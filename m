From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Sun, 29 Jan 2017 23:14:43 +0000
Message-ID: <22281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

###### Motivation for this change
wmutils-opt has some nice helpers that complement wmutils-core, but there was no package for that yet,
so I did it.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I hope that this is an acceptable PR. I have only used Nix for a few hours, so I am quite inexperienced.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22281
base-commit: 1a45ddeb2d5a8802c34659d99ad9ae8e19c73641
