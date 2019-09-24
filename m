From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mailspring: init at 1.6.3
Date: Tue, 24 Sep 2019 21:16:51 +0000
Message-ID: <69384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69384
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was checking out Mailspring, and happened to find out that there wasn't a Nix package for it.  So here's the result after some poking around.  It uses more or less the same configuration option that previously existed for Nylas to enable Gnome3's keyring, since libsecret requires a functioning password storage option

I'm not totally sure what else I should do since this is my first time contributing :sweat_smile:

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69384
base-commit: 6339c5864ab63105f63f74f84a97096c5f6b7894
