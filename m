From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnscrypt-proxy2: 2.0.15 -> 2.0.20
Date: Thu, 14 Mar 2019 05:49:18 +0000
Message-ID: <57623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57623
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.20
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.19
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.18
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.17
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.16

Also, no need to pin to an old version of Go anymore.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

AFAICT not much to test: dnscrypt-proxy (1) is used plenty, but not 2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57623
base-commit: 92ec809473e02f34aa756eb9b725266e4d2a7fbf
