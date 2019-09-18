From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add mailspring
Date: Wed, 18 Sep 2019 15:02:17 +0000
Message-ID: <69027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69027
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I managed to make Mailspring run, so I am opening this PR with what I have, knowing it is incomplete (all the checkboxes below are unchecked).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

What is missing:
  * Adding a license, Mailspring advertise itself as opensource, but the mailsync engine is closed source, so I think the license should be set to unfree. Is it correct?
  * Maintainers?
  * Icons are missing from the "save attachment" dialogs (an maybe others). I suspect we need to set some environment variables, but I am not sure. Maybe someone can help. To me this is not such big issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69027
base-commit: eb59755f70b5f3d675de509178ebc57346d6601b
