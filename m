From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.4.0 -> 18.5.0
Date: Thu, 24 May 2018 17:54:42 +0000
Message-ID: <41040.c391804052@nixpkgs.nixlore.dev>
In-Reply-To: <41040@nixpkgs.nixlore.dev>
References: <41040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41040#issuecomment-391804052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41040&attempt_id=0a22f098-a3df-46d1-805b-cb6f6889eabd)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0/bin/smplayer
shrinking /nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0/bin/simple_web_server
gzipping man pages under /nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0/bin
patching script interpreter paths in /nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0
checking for references to /build in /nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/mll3p02g4sfglbg8d7z54y748z16rhwr-smplayer-18.5.0
```
