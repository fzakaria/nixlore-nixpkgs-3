From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eureka-editor: Init at 1.21
Date: Mon, 06 Aug 2018 15:26:02 +0000
Message-ID: <44171.c410747275@nixpkgs.nixlore.dev>
In-Reply-To: <44171@nixpkgs.nixlore.dev>
References: <44171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44171#issuecomment-410747275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44171&attempt_id=ec50925e-ff7d-4f7b-a9a2-0a70a39cb44e)

Attempted: eureka-editor

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21/man to /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21
shrinking /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21/bin/eureka
gzipping man pages under /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21/bin
patching script interpreter paths in /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21
checking for references to /build in /nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21...
/nix/store/hii7gikw1nj3mayp2px1y729k2dd4rr5-eureka-editor-1.21
```
