From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Mon, 29 Oct 2018 15:12:29 +0000
Message-ID: <49298.c433948361@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433948361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=193f2b5e-d259-43f5-ade4-96d456c42b8e)

Attempted: imagemagick7_light, imagemagick7Big

The following builds were skipped because they don't evaluate on aarch64-linux: vapoursynth

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev/lib  /nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev/bin
patching script interpreter paths in /nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev
/nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q1p2dyldwg3qfvpqp5hh62bw3zkh9bwh-imagemagick-7.0.8-14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/nn4c04ks2yjf9jvdrs9k2pjpikirsjk7-imagemagick-7.0.8-14-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nn4c04ks2yjf9jvdrs9k2pjpikirsjk7-imagemagick-7.0.8-14-doc
checking for references to /build in /nix/store/nn4c04ks2yjf9jvdrs9k2pjpikirsjk7-imagemagick-7.0.8-14-doc...
```
