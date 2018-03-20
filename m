From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_original: 8d -> 9c
Date: Tue, 20 Mar 2018 18:29:47 +0000
Message-ID: <37476.c374708192@nixpkgs.nixlore.dev>
In-Reply-To: <37476@nixpkgs.nixlore.dev>
References: <37476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37476#issuecomment-374708192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37476&attempt_id=d9040199-c603-4937-a089-87e0ffbb5d4a)

Attempted: libjpeg_original

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gv0n0wvn91nj88cn05vqvn7m77a59siw-libjpeg-9c-dev/lib
patching script interpreter paths in /nix/store/gv0n0wvn91nj88cn05vqvn7m77a59siw-libjpeg-9c-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6xx9ljscrnd6c2jv0f6bw6pm1cvy9jj5-libjpeg-9c/lib
patching script interpreter paths in /nix/store/6xx9ljscrnd6c2jv0f6bw6pm1cvy9jj5-libjpeg-9c
gzipping man pages under /nix/store/ax233zd1zgp76g6lbx2id0dip5nxzd70-libjpeg-9c-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ax233zd1zgp76g6lbx2id0dip5nxzd70-libjpeg-9c-man
/nix/store/nifcpn2q3sls649jnwicv62nc9wkgman-libjpeg-9c-bin
```
