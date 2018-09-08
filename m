From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Sat, 08 Sep 2018 22:39:32 +0000
Message-ID: <29478.c419677457@nixpkgs.nixlore.dev>
In-Reply-To: <29478@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#issuecomment-419677457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.29478&attempt_id=d22ab639-b71a-4994-b3f0-e7cfa5d6865a)

Attempted: roswell

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sazsnx8yds4cfgbmb5dcy87nykbqhysw-roswell-17.9.10.82
shrinking /nix/store/sazsnx8yds4cfgbmb5dcy87nykbqhysw-roswell-17.9.10.82/bin/ros
gzipping man pages under /nix/store/sazsnx8yds4cfgbmb5dcy87nykbqhysw-roswell-17.9.10.82/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sazsnx8yds4cfgbmb5dcy87nykbqhysw-roswell-17.9.10.82/bin
patching script interpreter paths in /nix/store/sazsnx8yds4cfgbmb5dcy87nykbqhysw-roswell-17.9.10.82
checking for references to /build in /nix/store/sazsnx8yds4cfgbmb5dcy87nykbqhysw-roswell-17.9.10.82...
building '/nix/store/ai9b9x44rbpybzfcfz18lap12sp3r8zr-roswell-17.9.10.82.drv'...
/nix/store/inplnh1w4wsy4cm4b9g3fq9vqv8mwvrz-roswell-17.9.10.82
```
