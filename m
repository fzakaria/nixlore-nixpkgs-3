From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gresecurity: correct kernel parameter docs to use an existing option
Date: Sun, 12 Mar 2017 08:06:27 +0000
Message-ID: <23789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23789
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To fix invalid docs.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


I did `nixos-rebuild boot`, it worked with corrected option name. Didn't test building the docs.

---

Patch should also be applied to 16.09, since it also is affected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23789
base-commit: c52b7510b5efe30ed7a1fecba84214796ad966e0
