From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 16:52:51 +0000
Message-ID: <37662.c375730745@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375730745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=8d1f7467-d5c2-49cc-ab56-85fcc18b4b95)

Attempted: libdvdnav, libdvdread

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libdvdnav-6.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7hranqxn84yk1gi45y74g5ypvgj9yil5-libdvdnav-6.0.0
shrinking /nix/store/7hranqxn84yk1gi45y74g5ypvgj9yil5-libdvdnav-6.0.0/lib/libdvdnav.so.4.2.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7hranqxn84yk1gi45y74g5ypvgj9yil5-libdvdnav-6.0.0/lib
patching script interpreter paths in /nix/store/7hranqxn84yk1gi45y74g5ypvgj9yil5-libdvdnav-6.0.0
checking for references to /build in /nix/store/7hranqxn84yk1gi45y74g5ypvgj9yil5-libdvdnav-6.0.0...
/nix/store/7hranqxn84yk1gi45y74g5ypvgj9yil5-libdvdnav-6.0.0
/nix/store/dr0ps08716fhniggawzg9f9s7d74r8v7-libdvdread-6.0.0
```
