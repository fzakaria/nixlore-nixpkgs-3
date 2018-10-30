From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable libdrm
Date: Tue, 30 Oct 2018 08:05:27 +0000
Message-ID: <49389.c434206909@nixpkgs.nixlore.dev>
In-Reply-To: <49389@nixpkgs.nixlore.dev>
References: <49389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49389#issuecomment-434206909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49389&attempt_id=8047f259-c15e-49d3-a3e5-abdad66c599a)

Attempted: ffmpeg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y41w4fqklrwjmk27bm2apbkcrvzhj8gn-ffmpeg-3.4.4-man
gzipping man pages under /nix/store/y41w4fqklrwjmk27bm2apbkcrvzhj8gn-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y41w4fqklrwjmk27bm2apbkcrvzhj8gn-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/y41w4fqklrwjmk27bm2apbkcrvzhj8gn-ffmpeg-3.4.4-man...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
Moving /nix/store/rz4y5wpkdk26a9ziivp3ki0q5j8g9513-ffmpeg-3.4.4/bin to /nix/store/sfnjr6h3vq15ldgc8d8ljfr8carvdgfk-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/rz4y5wpkdk26a9ziivp3ki0q5j8g9513-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/rz4y5wpkdk26a9ziivp3ki0q5j8g9513-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/28dxy0f9fjhcysjbf27niznh7kq1i6dh-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/rz4y5wpkdk26a9ziivp3ki0q5j8g9513-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
```
