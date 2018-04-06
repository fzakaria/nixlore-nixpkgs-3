From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: 1.7.2 -> 1.8.0
Date: Fri, 06 Apr 2018 18:05:50 +0000
Message-ID: <38517.c379331944@nixpkgs.nixlore.dev>
In-Reply-To: <38517@nixpkgs.nixlore.dev>
References: <38517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38517#issuecomment-379331944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38517&attempt_id=2b39f8a1-f5c1-4de2-a3d5-87a891374ef6)

Attempted: openttd

Partial log (click to expand)
```
[INSTALL] Installing OpenTTD
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0
shrinking /nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0/bin/.openttd-wrapped
gzipping man pages under /nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0/bin
patching script interpreter paths in /nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0
checking for references to /build in /nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0...
/nix/store/ggg27r70d83i7ssamx0rffyjyw36kp1r-openttd-1.8.0
```
