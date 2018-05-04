From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup-generator: add postFixup
Date: Fri, 04 May 2018 22:48:39 +0000
Message-ID: <38961.c386754054@nixpkgs.nixlore.dev>
In-Reply-To: <38961@nixpkgs.nixlore.dev>
References: <38961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38961#issuecomment-386754054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38961&attempt_id=d470ea66-9ee5-4bf8-adb5-1f24ae7f6851)

Attempted: systemd-cryptsetup-generator

Partial log (click to expand)
```
shrinking /nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator/lib/systemd/systemd-cryptsetup
shrinking /nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator/lib/systemd/libsystemd-shared-238.so
shrinking /nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator/lib/systemd/system-generators/systemd-cryptsetup-generator
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator/lib
patching script interpreter paths in /nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator
checking for references to /build in /nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator...
warning: working around a Linux kernel bug by creating a hole of 2093056 bytes in ‘/nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator/lib/systemd/system-generators/systemd-cryptsetup-generator’
warning: working around a Linux kernel bug by creating a hole of 2088960 bytes in ‘/nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator/lib/systemd/systemd-cryptsetup’
/nix/store/x3y6pm0zh7s2vgdy2jhym87dam9s0zd7-systemd-cryptsetup-generator
```
