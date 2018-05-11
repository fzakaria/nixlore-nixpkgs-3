From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.0.0 -> 3.4.1.0
Date: Fri, 11 May 2018 18:12:28 +0000
Message-ID: <40339.c388443139@nixpkgs.nixlore.dev>
In-Reply-To: <40339@nixpkgs.nixlore.dev>
References: <40339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40339#issuecomment-388443139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40339&attempt_id=6f0e93cb-f023-4df2-8ad2-ea6e4d64839c)

Attempted: emby

Partial log (click to expand)
```
no configure script, doing nothing
building
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4wa5p4gxvb0ii69r2w2bn109n873wqav-emby-3.4.1.0/bin
patching script interpreter paths in /nix/store/4wa5p4gxvb0ii69r2w2bn109n873wqav-emby-3.4.1.0
/nix/store/4wa5p4gxvb0ii69r2w2bn109n873wqav-emby-3.4.1.0
```
