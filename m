From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] consul: 1.4.2 -> 1.5.1
Date: Mon, 10 Jun 2019 03:05:33 +0000
Message-ID: <62921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62921
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changelogs, read careful for security and compatibility:

* https://github.com/hashicorp/consul/blob/v1.5.1/CHANGELOG.md
* https://github.com/hashicorp/consul/blob/v1.5.0/CHANGELOG.md
  **CVE-2019-9900 and CVE-2019-9901**
* https://github.com/hashicorp/consul/blob/v1.4.5/CHANGELOG.md
* https://github.com/hashicorp/consul/blob/v1.4.4/CHANGELOG.md
  **CVE-2019-9764** (introduced in 1.4.3)
* https://github.com/hashicorp/consul/blob/v1.4.3/CHANGELOG.md

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62921
base-commit: 0a59b4d3b4a68920ec2fdd4d43b6d8118287f473
