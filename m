From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.09.16 -> 18.10.08
Date: Sun, 14 Oct 2018 03:21:21 +0000
Message-ID: <48370.c429593235@nixpkgs.nixlore.dev>
In-Reply-To: <48370@nixpkgs.nixlore.dev>
References: <48370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48370#issuecomment-429593235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48370&attempt_id=35e50ece-8e46-498e-a7c2-7d1a53390af0)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08
shrinking /nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08/bin/.shotcut-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08/bin
patching script interpreter paths in /nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08
/nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/ajhhpzih9110ap2s5lp1j8bykh25bjpx-shotcut-18.10.08
```
