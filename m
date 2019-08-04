From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mysql57: 5.7.25 -> 5.7.27 [backport]
Date: Sun, 04 Aug 2019 15:30:21 +0000
Message-ID: <65954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65954
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88770b01d5399c987e539896f28b38609d93e8f6)

###### Motivation for this change
- minor version bump
- [CVE-2019-2566](https://broken.sh/issues/CVE-2019-2566)
- [CVE-2019-2581](https://broken.sh/issues/CVE-2019-2581)
- [CVE-2019-2592](https://broken.sh/issues/CVE-2019-2592)
- [CVE-2019-2614](https://broken.sh/issues/CVE-2019-2614)
- [CVE-2019-2627](https://broken.sh/issues/CVE-2019-2627)
- [CVE-2019-2628](https://broken.sh/issues/CVE-2019-2628)
- [CVE-2019-2632](https://broken.sh/issues/CVE-2019-2632)
- [CVE-2019-2683](https://broken.sh/issues/CVE-2019-2683)
- [CVE-2019-2737](https://broken.sh/issues/CVE-2019-2737)
- [CVE-2019-2738](https://broken.sh/issues/CVE-2019-2738)
- [CVE-2019-2739](https://broken.sh/issues/CVE-2019-2739)
- [CVE-2019-2740](https://broken.sh/issues/CVE-2019-2740)
- [CVE-2019-2741](https://broken.sh/issues/CVE-2019-2741)
- [CVE-2019-2755](https://broken.sh/issues/CVE-2019-2755)
- [CVE-2019-2757](https://broken.sh/issues/CVE-2019-2757)
- [CVE-2019-2758](https://broken.sh/issues/CVE-2019-2758)
- [CVE-2019-2774](https://broken.sh/issues/CVE-2019-2774)
- [CVE-2019-2778](https://broken.sh/issues/CVE-2019-2778)
- [CVE-2019-2791](https://broken.sh/issues/CVE-2019-2791)
- [CVE-2019-2797](https://broken.sh/issues/CVE-2019-2797)
- [CVE-2019-2805](https://broken.sh/issues/CVE-2019-2805)
- [CVE-2019-2819](https://broken.sh/issues/CVE-2019-2819)
- backport of #65950

[Changelog](https://dev.mysql.com/doc/relnotes/mysql/5.7/en/)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65954
base-commit: 90b1b55e3e108e90c93f1c13edd7beab35379ea5
