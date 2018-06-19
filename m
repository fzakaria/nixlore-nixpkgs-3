From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpfm: 4.9.0 -> 4.10.0
Date: Tue, 19 Jun 2018 17:20:02 +0000
Message-ID: <42004.c398477849@nixpkgs.nixlore.dev>
In-Reply-To: <42004@nixpkgs.nixlore.dev>
References: <42004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42004#issuecomment-398477849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42004&attempt_id=d00a4620-01ba-4911-9ac3-9d6c48131050)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.0/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0
shrinking /nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0/lib/libpfm.so.4.10.0
gzipping man pages under /nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0/lib
patching script interpreter paths in /nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0
checking for references to /build in /nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0...
/nix/store/a5y6pjc1h6ckpwxf1dhn6jwim7msp7nl-libpfm-4.10.0
```
