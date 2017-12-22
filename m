From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Prosody 0.10.0
Date: Fri, 22 Dec 2017 00:50:39 +0000
Message-ID: <32960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Prosody 0.10 most notably introduces long-awaited support for the XEPs Message Carbons and Message Archive Management.
See the [release notes](http://blog.prosody.im/prosody-0-10-0-released/) for more detail.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

*Note:* Some module names now gained an underscore in their name, and therefore, with the current system, need a snake case option name instead of a camel case one – ideas for improvements welcome. 😉 I searched for a nix function to convert camelCase attribute names to snake_case for the config, but could not find something like this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32960
base-commit: 607d8cbfd718f96c3171d23a32d40d92755d4687
