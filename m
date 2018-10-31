From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.14.0 -> 1.15.0
Date: Wed, 31 Oct 2018 19:52:08 +0000
Message-ID: <49548.c434824839@nixpkgs.nixlore.dev>
In-Reply-To: <49548@nixpkgs.nixlore.dev>
References: <49548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49548#issuecomment-434824839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49548&attempt_id=e9de794e-51e9-456b-98f5-b762fdbd2187)

Attempted: c-ares

Partial log (click to expand)
```
make[1]: Leaving directory '/build/c-ares-1.15.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0
shrinking /nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0/lib/libcares.so.2.3.0
gzipping man pages under /nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0/lib
patching script interpreter paths in /nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0
checking for references to /build in /nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0...
/nix/store/ghb5ymx9vb9l6nh6ww2xr7fm7yymk57n-c-ares-1.15.0
```
