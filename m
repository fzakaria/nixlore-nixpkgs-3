From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_25: 0.25.1 -> 0.26.3
Date: Tue, 20 Mar 2018 18:14:47 +0000
Message-ID: <37474.c374702819@nixpkgs.nixlore.dev>
In-Reply-To: <37474@nixpkgs.nixlore.dev>
References: <37474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37474#issuecomment-374702819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37474&attempt_id=78768fb9-ec3c-416b-8356-c15050f8c883)

Attempted: libgit2_0_25

Partial log (click to expand)
```
-- Installing: /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3/include/git2/reset.h
-- Installing: /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3
shrinking /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3/lib/libgit2.so.0.26.3
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3/lib
patching script interpreter paths in /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3
checking for references to /tmp/nix-build-libgit2-0.26.3.drv-0 in /nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3...
/nix/store/6ky8njgnkgk8jc7ihr9gm6q89jfdmbh9-libgit2-0.26.3
```
