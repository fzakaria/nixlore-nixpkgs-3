From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gohufont: 2.0 -> 2.1
Date: Sat, 02 Mar 2019 15:45:18 +0000
Message-ID: <56707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56707
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#35003 

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested in X.org and linux framebuffer
- [x] Tested compilation of all pkgs that depend on this change (none)
- [x] Tested execution of all binary files (none)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

notes: the 2x scaled fonts can't be properly converted to pcf and entirely to psf. It appears to be a problem with the font itself as two different tools are giving the same result.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56707
base-commit: c484d9b5011a3c710424ea14332d02047ff12b39
