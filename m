From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 19:11:25 +0000
Message-ID: <42940.c408977071@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-408977071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=947126af-52e6-433b-a889-c1af04541095)

Attempted: xapian

Partial log (click to expand)
```
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zb4g8dsyrvycvrqvfxm5yjzc3dg81zq-xapian-1.4.7/lib  /nix/store/9zb4g8dsyrvycvrqvfxm5yjzc3dg81zq-xapian-1.4.7/bin
patching script interpreter paths in /nix/store/9zb4g8dsyrvycvrqvfxm5yjzc3dg81zq-xapian-1.4.7
/nix/store/9zb4g8dsyrvycvrqvfxm5yjzc3dg81zq-xapian-1.4.7/bin/xapian-config: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/wi9hrk11hawa9ykyqm2fq2a2vadg1b4v-xapian-1.4.7-man/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wi9hrk11hawa9ykyqm2fq2a2vadg1b4v-xapian-1.4.7-man
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/sxnd8bqz43mfs76kq42nwjz171hhlmph-xapian-1.4.7-doc
/nix/store/9zb4g8dsyrvycvrqvfxm5yjzc3dg81zq-xapian-1.4.7
```
