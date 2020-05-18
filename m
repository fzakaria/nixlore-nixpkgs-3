From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libexif: 0.6.21 -> 0.6.22
Date: Mon, 18 May 2020 22:29:42 +0000
Message-ID: <88096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88096
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/libexif/libexif/releases/tag/libexif-0_6_22-release

###### Motivation for this change

- https://nvd.nist.gov/vuln/detail/CVE-2020-0093
- https://nvd.nist.gov/vuln/detail/CVE-2020-12767
- https://nvd.nist.gov/vuln/detail/CVE-2020-13112
- https://nvd.nist.gov/vuln/detail/CVE-2020-13113
- https://nvd.nist.gov/vuln/detail/CVE-2020-13114

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88096
base-commit: 760aa782a7eab73d20c5b3c61d22091efd5c7cca
