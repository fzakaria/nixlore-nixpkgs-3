From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: 0.16.0 -> 0.16.2
Date: Wed, 08 Aug 2018 09:03:25 +0000
Message-ID: <44690.c411338232@nixpkgs.nixlore.dev>
In-Reply-To: <44690@nixpkgs.nixlore.dev>
References: <44690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44690#issuecomment-411338232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44690&attempt_id=cdff8ad5-614c-4b93-935d-308b1d308eff)

Attempted: sord

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2
shrinking /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2/bin/sord_validate
shrinking /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2/bin/sordi
shrinking /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2/lib/libsord-0.so.0.16.2
gzipping man pages under /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2/lib  /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2/bin
patching script interpreter paths in /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2
checking for references to /build in /nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2...
/nix/store/s0vbrmqjsxnf482fqdxyhdxd8kjqgqv8-sord-0.16.2
```
