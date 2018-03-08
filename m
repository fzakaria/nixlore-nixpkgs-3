From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.2.70.0 -> 3.3.0.0
Date: Thu, 08 Mar 2018 15:04:50 +0000
Message-ID: <36516.c371513747@nixpkgs.nixlore.dev>
In-Reply-To: <36516@nixpkgs.nixlore.dev>
References: <36516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36516#issuecomment-371513747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36516&attempt_id=1d807cc5-2746-4c37-8edb-03d2085be7a4)

Partial log (click to expand)
```
no configure script, doing nothing
building
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b3j0lggwkhpn0ra829jvjmy7jd467z4z-emby-3.3.0.0/bin
patching script interpreter paths in /nix/store/b3j0lggwkhpn0ra829jvjmy7jd467z4z-emby-3.3.0.0
/nix/store/b3j0lggwkhpn0ra829jvjmy7jd467z4z-emby-3.3.0.0
```
