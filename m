From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slic3r: patch to fix compile error if Boost > 1.55
Date: Tue, 26 Nov 2019 06:53:55 +0000
Message-ID: <74251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74251
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Compile error in Slic3r https://github.com/NixOS/nixpkgs/issues/74250

~~Patch is currently commented out (ie. this PR is currently equivalent to master), because I want to see it fail on the bot's build.~~

~~@GrahamcOfBorg build slic3r~~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review rev HEAD"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bjornfor @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74251
base-commit: 6d7145b96666e828d868d3b226f0141c44e89849
