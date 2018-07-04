From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 0.10.0 -> 0.11.0
Date: Wed, 04 Jul 2018 21:48:44 +0000
Message-ID: <43034.c402563663@nixpkgs.nixlore.dev>
In-Reply-To: <43034@nixpkgs.nixlore.dev>
References: <43034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43034#issuecomment-402563663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43034&attempt_id=39cfa6a4-e60e-4ac3-bd37-42cfec4a93d9)

Attempted: createrepo_c

Partial log (click to expand)
```
shrinking /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/bin/mergerepo_c
shrinking /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/bin/createrepo_c
shrinking /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/lib64/libcreaterepo_c.so.0.11.0
gzipping man pages under /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/lib64  /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/bin
patching script interpreter paths in /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0
checking for references to /build in /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0...
moving /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/lib64/* to /nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0/lib
/nix/store/gyvjcvhjnbvh5zk5n8kalfwvbbyibqcb-createrepo_c-0.11.0
```
