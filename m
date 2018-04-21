From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Sat, 21 Apr 2018 11:21:15 +0000
Message-ID: <37668.c383286628@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-383286628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=962aa63a-eb0e-4cee-9442-b78343df5c85)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/1mx40sc2kavnig499aphvap6f9w51s6l-ffmpeg-3.4.2-man/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1mx40sc2kavnig499aphvap6f9w51s6l-ffmpeg-3.4.2-man
checking for references to /build in /nix/store/1mx40sc2kavnig499aphvap6f9w51s6l-ffmpeg-3.4.2-man...
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
Moving /nix/store/2q3y3rjih9ir4f4l1rhjs0iqd7n1hcc0-ffmpeg-3.4.2/bin to /nix/store/5lqs4l8nfzqhs87gw901lkid92hyn3w8-ffmpeg-3.4.2-bin/bin
rmdir: failed to remove '/nix/store/2q3y3rjih9ir4f4l1rhjs0iqd7n1hcc0-ffmpeg-3.4.2': Directory not empty
Moving /nix/store/2q3y3rjih9ir4f4l1rhjs0iqd7n1hcc0-ffmpeg-3.4.2/share/ffmpeg/examples to /nix/store/7qv9jhklkglmqd7gkg2qxank2k6xml7y-ffmpeg-3.4.2-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/2q3y3rjih9ir4f4l1rhjs0iqd7n1hcc0-ffmpeg-3.4.2/share/ffmpeg': Directory not empty
/nix/store/5lqs4l8nfzqhs87gw901lkid92hyn3w8-ffmpeg-3.4.2-bin
```
