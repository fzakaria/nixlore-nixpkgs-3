From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.60.0 -> 7.61.0
Date: Mon, 16 Jul 2018 20:24:10 +0000
Message-ID: <43639.c405369989@nixpkgs.nixlore.dev>
In-Reply-To: <43639@nixpkgs.nixlore.dev>
References: <43639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43639#issuecomment-405369989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43639&attempt_id=76141dec-2d7b-42ea-a546-ebce7e4c796a)

Attempted: curl

Partial log (click to expand)
```
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7hqypqkfxl7ky3jhwf8wsrfz8g0i5c3-curl-7.61.0/lib
patching script interpreter paths in /nix/store/j7hqypqkfxl7ky3jhwf8wsrfz8g0i5c3-curl-7.61.0
gzipping man pages under /nix/store/8p4x9mamvhi9wyx5izxg15ys6gd5gxvh-curl-7.61.0-man/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8p4x9mamvhi9wyx5izxg15ys6gd5gxvh-curl-7.61.0-man
gzipping man pages under /nix/store/xjbyfxpx2zagvr1g674x9b8q4f1wr9fq-curl-7.61.0-devdoc/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xjbyfxpx2zagvr1g674x9b8q4f1wr9fq-curl-7.61.0-devdoc
/nix/store/xnpfyar1zp9hg2ki8pizrv7dhlrpi4j3-curl-7.61.0-bin
```
