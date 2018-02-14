From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Wed, 14 Feb 2018 20:56:34 +0000
Message-ID: <34600.c365742437@nixpkgs.nixlore.dev>
In-Reply-To: <34600@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#issuecomment-365742437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34600&attempt_id=43f22970-1c9c-4253-bb22-c86dc437335e)

Partial log (click to expand)
```
/tmp/nix-build-Sil-1.3.0.drv-0/source/Sil/src/util.c:238: warning: the use of `tmpnam' is dangerous, better use `mkstemp'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7bs46ajnzw51r105qawls18q93if5m14-Sil-1.3.0
shrinking /nix/store/7bs46ajnzw51r105qawls18q93if5m14-Sil-1.3.0/bin/.sil-wrapped
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bs46ajnzw51r105qawls18q93if5m14-Sil-1.3.0/bin 
patching script interpreter paths in /nix/store/7bs46ajnzw51r105qawls18q93if5m14-Sil-1.3.0
checking for references to /tmp/nix-build-Sil-1.3.0.drv-0 in /nix/store/7bs46ajnzw51r105qawls18q93if5m14-Sil-1.3.0...
/nix/store/7bs46ajnzw51r105qawls18q93if5m14-Sil-1.3.0
```
