From: "andriokha" <andriokha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] tor-browser-bundle-bin: 9.0.7 -> 9.0.9
Date: Fri, 10 Apr 2020 09:41:50 +0000
Message-ID: <84892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84892
X-GitHub-Login: andriokha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from #84838.

###### Motivation for this change
The current version of `tor-browser-bundle-bin` is out-of-date, has known security vulnerabilities and is no longer available for download.

###### Things done

Updated tor-browser-bundle-bin from 9.0.7 to 9.0.9:
- Security fixes:
   - https://www.mozilla.org/en-US/security/advisories/mfsa2020-13/
   - https://www.mozilla.org/en-US/security/advisories/mfsa2020-11/
- Full changelog:
   - https://blog.torproject.org/new-release-tor-browser-909
   - https://blog.torproject.org/new-release-tor-browser-908

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84892
base-commit: 60c4ddb97fd5a730b93d759754c495e1fe8a3544
