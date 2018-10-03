From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 4.2 -> 4.3
Date: Wed, 03 Oct 2018 16:57:58 +0000
Message-ID: <47777.c426714552@nixpkgs.nixlore.dev>
In-Reply-To: <47777@nixpkgs.nixlore.dev>
References: <47777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47777#issuecomment-426714552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47777&attempt_id=93f7ff5c-7fad-47d3-8a57-3f341d52f0d4)

Attempted: languagetool

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sw5pzq24j2z68n8nbnk48yai5k7ra7pd-LanguageTool-4.3/bin
patching script interpreter paths in /nix/store/sw5pzq24j2z68n8nbnk48yai5k7ra7pd-LanguageTool-4.3
/nix/store/sw5pzq24j2z68n8nbnk48yai5k7ra7pd-LanguageTool-4.3/share/testrules.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/sw5pzq24j2z68n8nbnk48yai5k7ra7pd-LanguageTool-4.3
```
