From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 5.20 -> 6.2
Date: Thu, 08 Nov 2018 15:51:43 +0000
Message-ID: <49911.c437045245@nixpkgs.nixlore.dev>
In-Reply-To: <49911@nixpkgs.nixlore.dev>
References: <49911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49911#issuecomment-437045245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49911&attempt_id=c4cd472e-69b4-45ca-925a-688350f9c69e)

Attempted: wcslib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2
shrinking /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2/lib/libwcs.so.6.2
shrinking /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2/bin/fitshdr
gzipping man pages under /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2/lib  /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2/bin
patching script interpreter paths in /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2
checking for references to /build in /nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2...
/nix/store/rrx0sqlkpndqdjbx3h08p2n1azvihn37-wcslib-6.2
```
