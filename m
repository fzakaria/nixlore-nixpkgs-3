From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: nuke reference to stdenv.cc, small clean up
Date: Fri, 02 Nov 2018 01:30:55 +0000
Message-ID: <49622.c435242282@nixpkgs.nixlore.dev>
In-Reply-To: <49622@nixpkgs.nixlore.dev>
References: <49622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49622#issuecomment-435242282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49622&attempt_id=9ded31eb-7947-4052-b033-4eeb3494aa8d)

Attempted: polybar

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1
shrinking /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1/bin/polybar-msg
shrinking /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1/bin/polybar
gzipping man pages under /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1/bin
patching script interpreter paths in /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1
checking for references to /build in /nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1...
/nix/store/azffr8rfk3n0w4fcvzy5m1hyhizy5m7i-polybar-3.2.1
```
