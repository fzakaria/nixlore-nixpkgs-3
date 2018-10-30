From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamf: 0.5.3 -> 2018-02-07, fix build
Date: Tue, 30 Oct 2018 15:41:47 +0000
Message-ID: <49468.c434352880@nixpkgs.nixlore.dev>
In-Reply-To: <49468@nixpkgs.nixlore.dev>
References: <49468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49468#issuecomment-434352880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49468&attempt_id=fa6bdb42-c838-4734-9eca-929236fedd35)

Attempted: bamf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zfi6yp948jsw6m2ly1sicisyllsng3vn-bamf-2018-02-07-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfi6yp948jsw6m2ly1sicisyllsng3vn-bamf-2018-02-07-dev/lib
patching script interpreter paths in /nix/store/zfi6yp948jsw6m2ly1sicisyllsng3vn-bamf-2018-02-07-dev
/nix/store/jfg6dy99a5s05brlyy46jvdw76x6cydd-bamf-2018-02-07
checking for references to /build in /nix/store/zfi6yp948jsw6m2ly1sicisyllsng3vn-bamf-2018-02-07-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/knaywcbmic30q1k5wki6py18lsknjv0g-bamf-2018-02-07-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/knaywcbmic30q1k5wki6py18lsknjv0g-bamf-2018-02-07-devdoc
checking for references to /build in /nix/store/knaywcbmic30q1k5wki6py18lsknjv0g-bamf-2018-02-07-devdoc...
```
