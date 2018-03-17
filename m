From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sat, 17 Mar 2018 18:53:47 +0000
Message-ID: <37267.c373944011@nixpkgs.nixlore.dev>
In-Reply-To: <37267@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#issuecomment-373944011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37267&attempt_id=9e58c268-05ca-4e64-ac8a-3f81529b5dab)

Attempted: libvorbis, tremor

Partial log (click to expand)
```
Patching '/nix/store/znxw2gqsh27mp4m1x7a1xcx0i2mqmr5n-libvorbis-1.3.6-dev/lib/pkgconfig/vorbisenc.pc' includedir to output /nix/store/znxw2gqsh27mp4m1x7a1xcx0i2mqmr5n-libvorbis-1.3.6-dev
Patching '/nix/store/znxw2gqsh27mp4m1x7a1xcx0i2mqmr5n-libvorbis-1.3.6-dev/lib/pkgconfig/vorbisfile.pc' includedir to output /nix/store/znxw2gqsh27mp4m1x7a1xcx0i2mqmr5n-libvorbis-1.3.6-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bc8wwhr7grrzf47h7cng4gl3r4k4p57d-libvorbis-1.3.6/lib
patching script interpreter paths in /nix/store/bc8wwhr7grrzf47h7cng4gl3r4k4p57d-libvorbis-1.3.6
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/znxw2gqsh27mp4m1x7a1xcx0i2mqmr5n-libvorbis-1.3.6-dev/lib
patching script interpreter paths in /nix/store/znxw2gqsh27mp4m1x7a1xcx0i2mqmr5n-libvorbis-1.3.6-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jscn68ld1hw3zp4s6l4wjrdkzg4i53zg-libvorbis-1.3.6-doc
```
