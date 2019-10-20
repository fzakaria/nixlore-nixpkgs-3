From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mediawiki: 1.33.0 -> 1.33.1
Date: Sun, 20 Oct 2019 01:48:41 +0000
Message-ID: <71415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71415
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://lists.wikimedia.org/pipermail/mediawiki-announce/2019-October/000236.html
https://www.mediawiki.org/wiki/Release_notes/1.33#Changes_since_MediaWiki_1.33.0

PR against master: https://github.com/NixOS/nixpkgs/pull/71369

Simple version bump. It does upgrade cleanly with no breakage to existing running instances.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @aanderse 
(As you requested in PR#71369)

@tomberek 
(Reviewer from PR#71369)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71415
base-commit: f63a24b8b7b8002086c43407ad4464e679bde578
