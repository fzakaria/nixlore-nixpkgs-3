From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove confuse (duplicate) and pommed (obsolete)
Date: Sun, 25 Nov 2018 18:19:26 +0000
Message-ID: <51036.c441460797@nixpkgs.nixlore.dev>
In-Reply-To: <51036@nixpkgs.nixlore.dev>
References: <51036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51036#issuecomment-441460797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51036&attempt_id=245953e3-ece8-44c3-b90d-df2a4640e428)

Attempted: tilda, i3status, libftdi1

The following builds were skipped because they don't evaluate on aarch64-linux: pommed_light

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x980bsrjw6c43k0h965rbqz60pbhh2vm-tilda-1.4.1
shrinking /nix/store/x980bsrjw6c43k0h965rbqz60pbhh2vm-tilda-1.4.1/bin/wrapped/tilda
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x980bsrjw6c43k0h965rbqz60pbhh2vm-tilda-1.4.1/bin
patching script interpreter paths in /nix/store/x980bsrjw6c43k0h965rbqz60pbhh2vm-tilda-1.4.1
checking for references to /build in /nix/store/x980bsrjw6c43k0h965rbqz60pbhh2vm-tilda-1.4.1...
/nix/store/x980bsrjw6c43k0h965rbqz60pbhh2vm-tilda-1.4.1
/nix/store/cpjikdms6p7hhyf3mkjg4mzb6zr34wav-i3status-2.12
/nix/store/g26qskibcb5gykj2n8jwrnh32ybv9siy-libftdi1-1.4
```
