From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] notmuch: 0.29.2 -> 0.29.3
Date: Thu, 06 Feb 2020 19:32:21 +0000
Message-ID: <79378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79378
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Minor update according to https://notmuchmail.org/news/release-0.29.3/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/7k3asg87azn9aa9d01qabca3kj49382r-notmuch-0.29.2	 417.8M
/nix/store/f9kbw5cy4x6mk51vaqy7sqh1w7j8a65s-notmuch-0.29.3	 417.8M

14 package built:
aerc afew alot astroid gmailieer muchsync neomutt notmuch notmuch-addrlookup notmuch-mutt python27Packages.notmuch python37Packages.notmuch python38Packages.alot python38Packages.notmuch

I "ran" all of them, except the pythons packages. By "running" I mean only with `-h` to see that they at least start.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79378
base-commit: cba54926dc7e390fa56dee63d5a211af4123ba76
