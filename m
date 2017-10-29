From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lame: 3.99.5 -> 3.100
Date: Sun, 29 Oct 2017 19:44:06 +0000
Message-ID: <30937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30937
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
CVEs

As per vulnix:

        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-13712
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9870
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2015-9101
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9869
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15018
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15045
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9411
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15046
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9872
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2015-9099
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2015-9100
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-15019
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9412
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-11720
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9871
        https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2017-9410

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30937
base-commit: af65f13e6803a97373cc3e749f64a77a83aa6d7f
