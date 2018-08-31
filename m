From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 22:05:25 +0000
Message-ID: <45880.c417800865@nixpkgs.nixlore.dev>
In-Reply-To: <45880@nixpkgs.nixlore.dev>
References: <45880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45880#issuecomment-417800865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45880&attempt_id=b1c60965-f446-434b-86b0-b053a2dd96e0)

Attempted: qgis

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/n0i8xwarlvln6qxx7wmmb1b5y8d0qlg0-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/n0i8xwarlvln6qxx7wmmb1b5y8d0qlg0-ffmpeg-3.4.4-man...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
Moving /nix/store/iq30872sn562w6733znbk5x256zawpmg-ffmpeg-3.4.4/bin to /nix/store/7qsw8pyzfmwc77xqjvgh3z7whdwq37h8-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/iq30872sn562w6733znbk5x256zawpmg-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/iq30872sn562w6733znbk5x256zawpmg-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/ji5w2lbz8v8plknwklqi49ysbjr7iv4r-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/iq30872sn562w6733znbk5x256zawpmg-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
cannot build derivation '/nix/store/8fp3npk18cgn6zh5nrr5ks6h2zzlza3v-grass-7.2.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/08f3g7n6a8bkjmpmszvkk39kh32bfqz8-qgis-2.18.22.drv': 8 dependencies couldn't be built
error: build of '/nix/store/08f3g7n6a8bkjmpmszvkk39kh32bfqz8-qgis-2.18.22.drv' failed
```
