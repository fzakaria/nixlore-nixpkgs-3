From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lsd2dsl: 0.4.1 -> 0.5.1
Date: Sun, 02 Feb 2020 21:01:52 +0000
Message-ID: <79118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79118
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* [Changelog](https://github.com/nongeneric/lsd2dsl/releases/tag/v0.5.1)
* Enable on darwin

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
$ nix path-info -Sh /nix/store/9yzb8mbjb49716q37cfdsfgcz7wiqcyl-lsd2dsl-0.4.1
/nix/store/9yzb8mbjb49716q37cfdsfgcz7wiqcyl-lsd2dsl-0.4.1	297.5M
$ nix path-info -Sh /nix/store/08f3si0fnjlkgm9ll0jm281hjn258y1l-lsd2dsl-0.5.1
/nix/store/08f3si0fnjlkgm9ll0jm281hjn258y1l-lsd2dsl-0.5.1	450.9M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79118
base-commit: 75a9868dbe66bff430d3e1c01b5067a1c48053c3
