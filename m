From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_10: init at 1.10 and set as default
Date: Thu, 22 Feb 2018 11:48:15 +0000
Message-ID: <35330.c367656708@nixpkgs.nixlore.dev>
In-Reply-To: <35330@nixpkgs.nixlore.dev>
References: <35330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35330#issuecomment-367656708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35330&attempt_id=dda3f639-5095-4779-af5a-71e8cc683cbd)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkr7d6kwj3vbfh12685lmd81x17kiy7p-go-md2man-1.0.6-bin/bin
patching script interpreter paths in /nix/store/fkr7d6kwj3vbfh12685lmd81x17kiy7p-go-md2man-1.0.6-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/c80f43925fgqid6v0703j2lx6l7iw7qm-direnv-2.14.0
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ab9i4l9r0pkdsjkxgxpl27mnrxarh800-go-md2man-1.0.6
cannot build derivation '/nix/store/d28jgxpbi6dyglcmkc2raig9qyr9lxyl-docker-17.12.0-ce.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d28jgxpbi6dyglcmkc2raig9qyr9lxyl-docker-17.12.0-ce.drv' failed
```
