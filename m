From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Fri, 29 Jun 2018 15:16:19 +0000
Message-ID: <42308.c401385771@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401385771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=dd6f112c-c228-4c20-8310-1228c826752d)

Attempted: faba-icon-theme

The following builds were skipped because they don't evaluate on x86_64-darwin: moka-icon-theme, arc-icon-theme, faba-mono-icons

Partial log (click to expand)
```
install flags: install
[0/1] Installing files.
Updating icon cache...
Installing subdir /private/tmp/nix-build-faba-icon-theme-4.3.drv-0/source/Faba to /nix/store/17nw868v8ysyvh1hdas7j45kdfzwc0lm-faba-icon-theme-4.3/share/icons/Faba
Running custom install script '/private/tmp/nix-build-faba-icon-theme-4.3.drv-0/source/meson/post_install.py'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/17nw868v8ysyvh1hdas7j45kdfzwc0lm-faba-icon-theme-4.3
/nix/store/17nw868v8ysyvh1hdas7j45kdfzwc0lm-faba-icon-theme-4.3
```
