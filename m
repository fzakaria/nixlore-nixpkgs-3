From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trayer: 1.1.7 -> 1.1.8
Date: Sat, 17 Mar 2018 12:36:25 +0000
Message-ID: <37178.c373916927@nixpkgs.nixlore.dev>
In-Reply-To: <37178@nixpkgs.nixlore.dev>
References: <37178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37178#issuecomment-373916927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37178&attempt_id=6119ee75-18a5-42ee-bc76-2e89b3f1af11)

Attempted: trayer

Partial log (click to expand)
```
install -m 755 trayer /nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8/bin
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8
shrinking /nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8/bin/trayer
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8/bin
patching script interpreter paths in /nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8
checking for references to /build in /nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8...
/nix/store/9dlxkhghhv96p3lcjn81syx2iy3yd84p-trayer-1.1.8
```
