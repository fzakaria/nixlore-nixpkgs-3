From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rebulk: 0.8.2 -> 0.9.0
Date: Mon, 12 Jun 2017 15:41:10 +0000
Message-ID: <26534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26534
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to build guessit-2.1.4:
[...]
creating build/bdist.linux-x86_64/wheel/guessit-2.1.4.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-guessit-2.1.4.drv-0/guessit-2.1.4/dist /tmp/nix-build-python2.7-guessit-2.1.4.drv-0/guessit-2.1.4
Processing ./guessit-2.1.4-py2-none-any.whl
Collecting rebulk>=0.9.0 (from guessit==2.1.4)
  Could not find a version that satisfies the requirement rebulk>=0.9.0 (from guessit==2.1.4) (from versions: )
No matching distribution found for rebulk>=0.9.0 (from guessit==2.1.4)
builder for ‘/nix/store/cnaxh7bmxwmks2vnfqis2xb23gvjsh92-python2.7-guessit-2.1.4.drv’ failed with exit code 1

###### Motivation for this change


###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26534
base-commit: 36728c6eb844da93bdff9fd0caa525cbd15311b8
