From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrentRasterbar: 1.1.9 -> 1.1.10
Date: Sun, 14 Oct 2018 13:24:40 +0000
Message-ID: <48402.c429626250@nixpkgs.nixlore.dev>
In-Reply-To: <48402@nixpkgs.nixlore.dev>
References: <48402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48402#issuecomment-429626250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48402&attempt_id=97aef463-ae67-4615-85fe-056948d86284)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ivk9776yq03gwbda0k4lch72yizwdx2n-libtorrent-rasterbar-1.1.10-dev/lib
patching script interpreter paths in /nix/store/ivk9776yq03gwbda0k4lch72yizwdx2n-libtorrent-rasterbar-1.1.10-dev
checking for references to /build in /nix/store/ivk9776yq03gwbda0k4lch72yizwdx2n-libtorrent-rasterbar-1.1.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1drvxb0gn30p4h81k6i6c0vs0n6zn3i6-libtorrent-rasterbar-1.1.10-python
shrinking /nix/store/1drvxb0gn30p4h81k6i6c0vs0n6zn3i6-libtorrent-rasterbar-1.1.10-python/lib/python2.7/site-packages/libtorrent.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1drvxb0gn30p4h81k6i6c0vs0n6zn3i6-libtorrent-rasterbar-1.1.10-python/lib
patching script interpreter paths in /nix/store/1drvxb0gn30p4h81k6i6c0vs0n6zn3i6-libtorrent-rasterbar-1.1.10-python
checking for references to /build in /nix/store/1drvxb0gn30p4h81k6i6c0vs0n6zn3i6-libtorrent-rasterbar-1.1.10-python...
/nix/store/38grqml2lwjw2f84nvl5sl1f8gvmarwk-libtorrent-rasterbar-1.1.10
```
