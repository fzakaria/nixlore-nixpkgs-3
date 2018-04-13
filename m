From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.3.0.0 -> 3.3.1.0
Date: Fri, 13 Apr 2018 13:12:22 +0000
Message-ID: <38900.c381130826@nixpkgs.nixlore.dev>
In-Reply-To: <38900@nixpkgs.nixlore.dev>
References: <38900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38900#issuecomment-381130826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38900&attempt_id=333a6faf-0413-439b-b908-fa57b47f51ae)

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
stripping (with command strip and flags -S) in /nix/store/acchrf003mzxd948xwsq452dww2z9k1c-emby-3.3.1.0/bin
patching script interpreter paths in /nix/store/acchrf003mzxd948xwsq452dww2z9k1c-emby-3.3.1.0
/nix/store/acchrf003mzxd948xwsq452dww2z9k1c-emby-3.3.1.0
```
