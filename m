From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Sun, 11 Mar 2018 19:04:17 +0000
Message-ID: <36822.c372140030@nixpkgs.nixlore.dev>
In-Reply-To: <36822@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#issuecomment-372140030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36822&attempt_id=1c018490-1843-4e0e-a4f4-643154f43d31)

Attempted: rush

Partial log (click to expand)
```
shrinking /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/bin/rushwho
shrinking /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/bin/rushlast
shrinking /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/sbin/rush
gzipping man pages under /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/bin  /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/sbin 
patching script interpreter paths in /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8
checking for references to /tmp/nix-build-rush-1.8.drv-0 in /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8...
moving /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/sbin/* to /nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8/bin
/nix/store/djl6bnh1p697ycl4s1v3021d3zjnql79-rush-1.8
```
