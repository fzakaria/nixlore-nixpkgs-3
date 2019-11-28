From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xournalpp: 1.0.15 -> 1.0.16
Date: Thu, 28 Nov 2019 09:13:36 +0000
Message-ID: <74454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74454
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Changelog](https://github.com/xournalpp/xournalpp/blob/master/CHANGELOG.md#1016)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/1mh89cap2pgag2vz5dznwrp6pnrpkcsl-xournalpp-1.0.15
/nix/store/1mh89cap2pgag2vz5dznwrp6pnrpkcsl-xournalpp-1.0.15	 190.6M
$ nix path-info -Sh /nix/store/kv64ydvr7ifdvy5npck8p3b32kkscg25-xournalpp-1.0.16
/nix/store/kv64ydvr7ifdvy5npck8p3b32kkscg25-xournalpp-1.0.16	 190.6M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @andrew-d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74454
base-commit: 570d75ef9eb21f3efb8c2fb30285bdb69dc4ca10
