From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.9.0 -> 1.10.0
Date: Thu, 06 Sep 2018 11:09:30 +0000
Message-ID: <46143.c419055736@nixpkgs.nixlore.dev>
In-Reply-To: <46143@nixpkgs.nixlore.dev>
References: <46143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46143#issuecomment-419055736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46143&attempt_id=db761ec8-97c0-47e8-a359-9b258b76b7ee)

Attempted: kops

Partial log (click to expand)
```
k8s.io/kops/cmd/kops
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kwclk5amvvc5ll749hzxirhg9r1wqqkj-kops-1.10.0-bin
shrinking /nix/store/kwclk5amvvc5ll749hzxirhg9r1wqqkj-kops-1.10.0-bin/bin/kops
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwclk5amvvc5ll749hzxirhg9r1wqqkj-kops-1.10.0-bin/bin
patching script interpreter paths in /nix/store/kwclk5amvvc5ll749hzxirhg9r1wqqkj-kops-1.10.0-bin
checking for references to /build in /nix/store/kwclk5amvvc5ll749hzxirhg9r1wqqkj-kops-1.10.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
```
