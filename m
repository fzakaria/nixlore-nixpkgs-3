From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: init at 2.6
Date: Mon, 08 Oct 2018 18:46:38 +0000
Message-ID: <47978.c427940479@nixpkgs.nixlore.dev>
In-Reply-To: <47978@nixpkgs.nixlore.dev>
References: <47978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47978#issuecomment-427940479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47978&attempt_id=18c8bfec-4ac0-4544-9483-8e5de8ad6839)

Attempted: midisheetmusic

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/08bg8zghf2pxvnl49wkc2qvrjg9408pj-midisheetmusic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/08bg8zghf2pxvnl49wkc2qvrjg9408pj-midisheetmusic/bin
patching script interpreter paths in /nix/store/08bg8zghf2pxvnl49wkc2qvrjg9408pj-midisheetmusic
checking for references to /build in /nix/store/08bg8zghf2pxvnl49wkc2qvrjg9408pj-midisheetmusic...
/nix/store/08bg8zghf2pxvnl49wkc2qvrjg9408pj-midisheetmusic
```
