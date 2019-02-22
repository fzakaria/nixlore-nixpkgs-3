From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] krb5: 1.15.2 -> 1.17
Date: Fri, 22 Feb 2019 07:56:57 +0000
Message-ID: <56182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56182
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Not sure why this is so far behind, bump to latest release.

Review/testing requested-- will be doing at least basic build testing
but help appreciated beyond that :).

 * https://web.mit.edu/kerberos/krb5-1.17/
 * https://web.mit.edu/kerberos/krb5-1.16/krb5-1.16.2.html
 * https://web.mit.edu/kerberos/krb5-1.16/krb5-1.16.1.html
 * https://web.mit.edu/kerberos/krb5-1.16/krb5-1.16.html
 * https://web.mit.edu/kerberos/krb5-1.15/krb5-1.15.3.html
 * https://web.mit.edu/kerberos/krb5-1.15/krb5-1.15.4.html
 * https://web.mit.edu/kerberos/krb5-1.15/krb5-1.15.5.html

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
GitHub: https://github.com/NixOS/nixpkgs/pull/56182
base-commit: 52a2414aaebcde64ef1d42d61ee60440eaf77df4
