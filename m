From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pb_cli: 1.0 -> 2019-03-10
Date: Sat, 09 Mar 2019 19:49:23 +0000
Message-ID: <57167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57167
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ptpb.pw was recently permanentely shut down (ptpb/pb#246), and was subsequently changed to point to 0x0.st (ptpb/pb_cli@6b9ce1ee45fe651d06d7c479a20026a173dd328b). The patches were removed because they were upstreamed (ptpb/pb_cli@cf22aa2c0c19c79356861986cc80bedb232eca7d). I think a backend change that has different behaviour would count as a version bump. It was also licensed as gpl3 (ptpb/pb_cli#12).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57167
base-commit: 1e7bac94014a429db63ed106b1ec8782414aed6c
