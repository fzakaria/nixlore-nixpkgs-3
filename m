From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-cryptsetup-generator: cryptsetup belongs to buildInputs
Date: Wed, 29 Aug 2018 16:22:43 +0000
Message-ID: <45754.c417014806@nixpkgs.nixlore.dev>
In-Reply-To: <45754@nixpkgs.nixlore.dev>
References: <45754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45754#issuecomment-417014806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45754&attempt_id=2217b330-1688-446c-ae57-f912871eda3d)

Attempted: systemd-cryptsetup-generator

Partial log (click to expand)
```
shrinking /nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239/lib/systemd/systemd-cryptsetup
shrinking /nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239/lib/systemd/libsystemd-shared-239.so
shrinking /nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239/lib/systemd/system-generators/systemd-cryptsetup-generator
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239/lib
patching script interpreter paths in /nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239
checking for references to /build in /nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239...
warning: working around a Linux kernel bug by creating a hole of 2088960 bytes in ‘/nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239/lib/systemd/systemd-cryptsetup’
warning: working around a Linux kernel bug by creating a hole of 2093056 bytes in ‘/nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239/lib/systemd/system-generators/systemd-cryptsetup-generator’
/nix/store/1vxwv5amls2sm9s5s10nr3rkp2v55045-systemd-cryptsetup-generator-239
```
