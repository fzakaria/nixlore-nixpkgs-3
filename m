From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Wed, 31 Oct 2018 00:20:36 +0000
Message-ID: <48734.c434517570@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-434517570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=37891d2d-ab50-4f4d-b377-c6f7b66081da)

Attempted: cairo, nghttp2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/v3in5kjnkmpv34c62lrpirxfj44hwc5l-cairo-1.16.0-dev/lib  /nix/store/v3in5kjnkmpv34c62lrpirxfj44hwc5l-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/v3in5kjnkmpv34c62lrpirxfj44hwc5l-cairo-1.16.0-dev
/nix/store/v3in5kjnkmpv34c62lrpirxfj44hwc5l-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v3in5kjnkmpv34c62lrpirxfj44hwc5l-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8rf84d78a3c5qdy94cpfy0kzjlljkjdp-cairo-1.16.0-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8rf84d78a3c5qdy94cpfy0kzjlljkjdp-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/8rf84d78a3c5qdy94cpfy0kzjlljkjdp-cairo-1.16.0-devdoc...
/nix/store/zj650n08890x9g5lh9cnlylcd752195d-cairo-1.16.0
/nix/store/ynllj6sm5l8j6xbkzy30ljsjg4dz4l9q-nghttp2-1.34.0-bin
```
