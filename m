From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vndr: init at 20161110-cf8678f
Date: Thu, 10 Nov 2016 20:47:01 +0000
Message-ID: <20318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20318
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[vndr](https://github.com/LK4D4/vndr) is a simple *golang* vendoring tool, which is inspired by docker vendor script that I tend to use on several projects.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] <del>Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`</del>
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Signed-off-by: Vincent Demeester <vincent@sbr.pm>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20318
base-commit: f263d9844e14ac95e6ec1fec0717e6738016d2db
