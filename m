From: "severen" <severen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adapta-gtk-theme: Init at 3.21.2
Date: Sat, 18 Jun 2016 11:39:06 +0000
Message-ID: <16307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16307
X-GitHub-Login: severen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to use the Adapta GTK theme with NixOS, so I packaged it for Nix. It should build on NixOS and Linux (OS X/macOS is not applicable AFAIK).
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X (N/A) 
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16307
base-commit: 2a16e37709ca9f9a766139e8f93a34a123c125e4
