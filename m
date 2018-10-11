From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Thu, 11 Oct 2018 05:19:02 +0000
Message-ID: <48108.c428823994@nixpkgs.nixlore.dev>
In-Reply-To: <48108@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#issuecomment-428823994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48108&attempt_id=3f61be60-77a4-49b1-a643-d6c6b71cd2aa)

Attempted: teleconsole

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d79ncdhshn72g8gfyb38rr3x4m55hbxc-teleconsole-0.4.0-bin
shrinking /nix/store/d79ncdhshn72g8gfyb38rr3x4m55hbxc-teleconsole-0.4.0-bin/bin/teleconsole
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d79ncdhshn72g8gfyb38rr3x4m55hbxc-teleconsole-0.4.0-bin/bin
patching script interpreter paths in /nix/store/d79ncdhshn72g8gfyb38rr3x4m55hbxc-teleconsole-0.4.0-bin
checking for references to /build in /nix/store/d79ncdhshn72g8gfyb38rr3x4m55hbxc-teleconsole-0.4.0-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/d79ncdhshn72g8gfyb38rr3x4m55hbxc-teleconsole-0.4.0-bin
```
