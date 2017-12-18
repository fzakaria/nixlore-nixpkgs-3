From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] atom-beta: 1.23.0-beta0->1.24.0-beta1
Date: Mon, 18 Dec 2017 14:40:45 +0000
Message-ID: <32810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32810
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A simple version bump; main was updated to 1.23 in 0be3f2cdd8fdad523e756b6899b0119fa43277af, it doesn't make sense to keep 1.23.0-beta0 around, does it?

/cc @NeQuissimus

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note: I have no idea what I'm doing. Seriously. I was just mimicking 0be3f2cdd8fdad523e756b6899b0119fa43277af. I think hash at least is correct (computed via `nix-hash --base32 --type sha256 --flat`). I hope I'm not just needlessly wasting anyone's time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32810
base-commit: 89df287f7919f8a99dd24ea68e4857d0da71ed8d
