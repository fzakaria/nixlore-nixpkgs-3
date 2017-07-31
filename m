From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Removed deprecation warning for networking.extraHosts
Date: Mon, 31 Jul 2017 07:34:43 +0000
Message-ID: <27791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27791
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It is a follow-up of #27105 
It added `networking.hosts` option as an upgrade of `networking.extraHosts`, which recieved a deprecation warning. However, @NeQuissimus stated a clear use-case for `networking.extraHosts`. This PR removes warning. No other changes needed.

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27791
base-commit: 740d76371e6c1c76bae4801fc5b736a796c1ebbe
