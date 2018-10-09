From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-alertmanager: 0.15.1 -> 0.15.2
Date: Tue, 09 Oct 2018 21:38:21 +0000
Message-ID: <48121.c428361967@nixpkgs.nixlore.dev>
In-Reply-To: <48121@nixpkgs.nixlore.dev>
References: <48121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48121#issuecomment-428361967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48121&attempt_id=8ec4bc32-3d82-4924-95ce-47e4896ed97e)

Attempted: prometheus-alertmanager

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin
shrinking /nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin/bin/alertmanager
shrinking /nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin/bin/amtool
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin/bin
patching script interpreter paths in /nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin
checking for references to /build in /nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/mxsa80j0ba2d79dp78yalw0qhgiqlnjy-alertmanager-0.15.2-bin
```
