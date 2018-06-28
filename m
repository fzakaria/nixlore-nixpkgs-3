From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.4 -> 2.6.5
Date: Thu, 28 Jun 2018 01:19:46 +0000
Message-ID: <42692.c400880175@nixpkgs.nixlore.dev>
In-Reply-To: <42692@nixpkgs.nixlore.dev>
References: <42692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42692#issuecomment-400880175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42692&attempt_id=127e79eb-a3d3-4615-83ea-d045aea9168f)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/878nb325fv2zc6rynvl21xa3bk62mi7v-lynis-2.6.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/878nb325fv2zc6rynvl21xa3bk62mi7v-lynis-2.6.5/bin
patching script interpreter paths in /nix/store/878nb325fv2zc6rynvl21xa3bk62mi7v-lynis-2.6.5
/nix/store/878nb325fv2zc6rynvl21xa3bk62mi7v-lynis-2.6.5/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/878nb325fv2zc6rynvl21xa3bk62mi7v-lynis-2.6.5...
/nix/store/878nb325fv2zc6rynvl21xa3bk62mi7v-lynis-2.6.5
```
