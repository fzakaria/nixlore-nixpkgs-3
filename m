From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] premake5: init at 5.0.0pre.alpha.11
Date: Wed, 29 Mar 2017 03:35:51 +0000
Message-ID: <24430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24430
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Premake 5 is necessary for building [otfcc](https://github.com/caryll/otfcc) (amongst other things).

I understand this is a package for pre-release software. While it does seem like Premake 5 has been in use for a couple of years despite the alpha nomenclature, I have not personally used it aside from building otfcc and cannot vouch for its stability or utility. If this PR is not appropriate for merging, do not feel bad about closing it! 

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24430
base-commit: da79d1f01f6bd70833543cab5308d2439c429f9e
