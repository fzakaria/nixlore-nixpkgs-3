From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Mon, 02 Jul 2018 20:21:51 +0000
Message-ID: <42308.c401922438@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401922438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=ffc592dd-e4f9-4aa3-a876-128dbdadb9a6)

Attempted: faba-icon-theme, moka-icon-theme

Partial log (click to expand)
```
[0/1] Installing files.
Updating icon cache...
Installing subdir /private/tmp/nix-build-faba-icon-theme-4.3.drv-0/source/Faba to /nix/store/iij7l47k1fkbwyn1q1nfff6s9z57n8dx-faba-icon-theme-4.3/share/icons/Faba
Running custom install script '/private/tmp/nix-build-faba-icon-theme-4.3.drv-0/source/meson/post_install.py'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/iij7l47k1fkbwyn1q1nfff6s9z57n8dx-faba-icon-theme-4.3
cannot build derivation '/nix/store/4q0zv94f4bcf9qyr9xlfdjdjcgm0ds5z-moka-icon-theme-5.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4q0zv94f4bcf9qyr9xlfdjdjcgm0ds5z-moka-icon-theme-5.4.0.drv' failed
```
