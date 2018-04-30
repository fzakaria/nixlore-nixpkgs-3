From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uget-integrator: init at 1.0.0
Date: Mon, 30 Apr 2018 02:51:13 +0000
Message-ID: <39701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39701
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add the [`uget-integrator`](https://github.com/ugetdm/uget-integrator) package, a native messaging host to integrate [uGet Download Manager](http://ugetdm.com/) with web browsers.

In order to use it with Firefox, the [uGet Integration add-on](https://addons.mozilla.org/en-US/firefox/addon/ugetintegration/) should be installed by the user.

Screenshot:
![199705](https://user-images.githubusercontent.com/1217934/39413958-132454d6-4c08-11e8-9cd5-601006df9250.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39701
base-commit: cf994a3d3d14272f624e20d1c3c64f86a27904a1
