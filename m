From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.foolscap: 0.12.6 -> 0.13.1
Date: Mon, 29 Oct 2018 11:04:04 +0000
Message-ID: <49012.c433870513@nixpkgs.nixlore.dev>
In-Reply-To: <49012@nixpkgs.nixlore.dev>
References: <49012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49012#issuecomment-433870513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49012&attempt_id=d8c53e9e-de1d-4c47-9aaf-9919f1ce6256)

Attempted: python27Packages.foolscap

Partial log (click to expand)
```
/private/tmp/nix-build-python2.7-foolscap-0.13.1.drv-0/foolscap-0.13.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1/lib  /nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1/bin
patching script interpreter paths in /nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1
wrapping `/nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1/bin/flappclient'...
wrapping `/nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1/bin/flappserver'...
wrapping `/nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1/bin/flogtool'...
running install tests
/nix/store/xjchg8xfyyrjgiaydjdlp8dp17j8w6aa-python2.7-foolscap-0.13.1
```
