From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Thu, 05 Sep 2019 21:33:02 +0000
Message-ID: <68175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change
Closes #68123.
Opened in WIP because its 'final form' is blocked on external input and so people can already use it and packaging effort isn't duplicated.

###### Things to do
- [x] Get a fixed URL for the debian package or use the normal package and pull the icon from AUR.
- [x] Fix narrator (`libfliteWrapper.so`)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cpages @ryantm @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68175
base-commit: 4a719e28847755757cad8cf6417a3bb9b990714c
