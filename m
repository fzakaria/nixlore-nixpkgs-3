From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-appraise: init unstable at 2018-02-26
Date: Tue, 18 Sep 2018 07:59:16 +0000
Message-ID: <46781.c422294322@nixpkgs.nixlore.dev>
In-Reply-To: <46781@nixpkgs.nixlore.dev>
References: <46781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46781#issuecomment-422294322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46781&attempt_id=3de6c9b5-dafa-4148-a789-660728c83021)

Attempted: gitAndTools.git-appraise

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v5ng36n65xp0hf14mnvjv0pgzvj1q5ic-git-appraise-unstable-2018-02-26-bin
shrinking /nix/store/v5ng36n65xp0hf14mnvjv0pgzvj1q5ic-git-appraise-unstable-2018-02-26-bin/bin/git-appraise
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5ng36n65xp0hf14mnvjv0pgzvj1q5ic-git-appraise-unstable-2018-02-26-bin/bin
patching script interpreter paths in /nix/store/v5ng36n65xp0hf14mnvjv0pgzvj1q5ic-git-appraise-unstable-2018-02-26-bin
checking for references to /build in /nix/store/v5ng36n65xp0hf14mnvjv0pgzvj1q5ic-git-appraise-unstable-2018-02-26-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/v5ng36n65xp0hf14mnvjv0pgzvj1q5ic-git-appraise-unstable-2018-02-26-bin
```
