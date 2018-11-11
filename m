From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox: 0.74 -> 0.74-2
Date: Sun, 11 Nov 2018 03:05:50 +0000
Message-ID: <50216.c437639850@nixpkgs.nixlore.dev>
In-Reply-To: <50216@nixpkgs.nixlore.dev>
References: <50216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50216#issuecomment-437639850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50216&attempt_id=a20e138d-5648-412d-8205-6c87e75f5375)

Attempted: SDL_sound, dosbox

Partial log (click to expand)
```
make[2]: Leaving directory '/build/dosbox-0.74-2'
make[1]: Leaving directory '/build/dosbox-0.74-2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wndl0arcy84db53iwkir73gcbgychpzb-dosbox-0.74-2
shrinking /nix/store/wndl0arcy84db53iwkir73gcbgychpzb-dosbox-0.74-2/bin/dosbox
gzipping man pages under /nix/store/wndl0arcy84db53iwkir73gcbgychpzb-dosbox-0.74-2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wndl0arcy84db53iwkir73gcbgychpzb-dosbox-0.74-2/bin
patching script interpreter paths in /nix/store/wndl0arcy84db53iwkir73gcbgychpzb-dosbox-0.74-2
checking for references to /build in /nix/store/wndl0arcy84db53iwkir73gcbgychpzb-dosbox-0.74-2...
```
