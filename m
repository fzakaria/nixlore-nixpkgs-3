From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gpaste: 3.28.1 -> 3.28.2
Date: Fri, 20 Apr 2018 12:39:13 +0000
Message-ID: <39238.c383082779@nixpkgs.nixlore.dev>
In-Reply-To: <39238@nixpkgs.nixlore.dev>
References: <39238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39238#issuecomment-383082779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39238&attempt_id=538fdc69-b811-4ea3-9dac-1bab69d8e34d)

Attempted: gnome3.gpaste

Partial log (click to expand)
```
shrinking /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/lib/libgpaste.so.11.0.1
shrinking /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/bin/.gpaste-client-wrapped
shrinking /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/libexec/gpaste/.gpaste-daemon-wrapped
shrinking /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/libexec/gpaste/.gpaste-ui-wrapped
gzipping man pages under /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/lib  /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/libexec  /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2/bin
patching script interpreter paths in /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2
checking for references to /build in /nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2...
/nix/store/afbr4mvzpvcfbsmnsdshp10k0x91ngi7-gpaste-3.28.2
```
