From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] jetbrains.*: 2019.3.x -> 2019.3.x+1
Date: Thu, 23 Jan 2020 12:37:12 +0000
Message-ID: <78357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78357
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update JetBrains products to latest versions in 2019.3 series. Also includes update of the JetBrains JDK to match the version that is bundled with the default download of the products: 520.30.

This PR has one commit per package. Let me know it squashing it would be preferable.

**Release notes:**
 * [CLion 2019.3.3](https://blog.jetbrains.com/clion/2020/01/clion-2019-3-3-bug-fix-update/)
 * [DataGrip 2019.3.2](https://blog.jetbrains.com/datagrip/2020/01/22/datagrip-2019-3-2-virtual-foreign-keys-and-more/)
 * [IDEA 2019.3.2](https://blog.jetbrains.com/idea/2020/01/intellij-idea-2019-3-2-is-out/)
 * [PhpStorm 2019.3.2](https://blog.jetbrains.com/phpstorm/2020/01/phpstorm-2019-3-2-is-released/)
 * [PyCharm 2019.3.2](https://blog.jetbrains.com/pycharm/2020/01/pycharm-2019-3-2/)
 * [WebStorm 2019.3.2](https://blog.jetbrains.com/webstorm/2020/01/webstorm-2019-3-2-is-available/)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78357
base-commit: a605fcabae350b4106bfa75102bee64c1bddec3f
