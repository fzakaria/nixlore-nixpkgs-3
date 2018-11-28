From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Wed, 28 Nov 2018 01:04:09 +0000
Message-ID: <49633.c442278657@nixpkgs.nixlore.dev>
In-Reply-To: <49633@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#issuecomment-442278657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49633&attempt_id=1266ee70-8c49-431d-bd28-6e104ba9738c)

Attempted: pulumi-bin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4f6ggf2ii4daxwbb5r4l4cr2g7ff4wjy-pulumi-0.16.2/bin
patching script interpreter paths in /nix/store/4f6ggf2ii4daxwbb5r4l4cr2g7ff4wjy-pulumi-0.16.2
/nix/store/4f6ggf2ii4daxwbb5r4l4cr2g7ff4wjy-pulumi-0.16.2/bin/pulumi-resource-pulumi-nodejs: interpreter directive changed from "/bin/sh" to "/nix/store/sv35yjk452mggg76bz94nppibj96a66h-bash-4.4-p23/bin/sh"
/nix/store/4f6ggf2ii4daxwbb5r4l4cr2g7ff4wjy-pulumi-0.16.2
```
