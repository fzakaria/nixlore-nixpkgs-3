From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] mpv: fix CVE-2018-6460
Date: Wed, 07 Feb 2018 09:24:12 +0000
Message-ID: <34693.c363707572@nixpkgs.nixlore.dev>
In-Reply-To: <34693@nixpkgs.nixlore.dev>
References: <34693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34693#issuecomment-363707572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34693&attempt_id=44aa3702-cb7a-402d-89d8-96a6491a5bc0)

Partial log (click to expand)
```
'install' finished successfully (0.595s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0
shrinking /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0/lib/libmpv.so.1.25.0
shrinking /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0/share/man/
stripping (with flags -S) in /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0/lib  /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0/bin 
patching script interpreter paths in /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0
checking for references to /tmp/nix-build-mpv-0.27.0.drv-0 in /nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0...
/nix/store/ipk1w7g2d8hwva8c64bx24sf5bv9xppx-mpv-0.27.0
```
