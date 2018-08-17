From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rubygems: 2.7.6 -> 2.7.7 and update src URL to official HTTPS location
Date: Fri, 17 Aug 2018 17:31:24 +0000
Message-ID: <45275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45275
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Rubygems 2.7.7 was released in May[1] which fixes some bugs. I also updated the `src`'s URL to use the official HTTPS location in a separate commit in this PR branch.

[1] https://blog.rubygems.org/2018/05/18/2.7.7-released.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- N/A [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`): `tested ./result/bin/ruby --version`
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md): `I created a separate commit for changing the URL location for the source to the official HTTPS location for the archive and created appropriate commit messages for both changes.`

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45275
base-commit: aa5a93e21d77e2c2464b39a5f4dabbfebfb225b4
