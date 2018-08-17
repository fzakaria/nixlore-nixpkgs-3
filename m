From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.23 -> 4.1.24
Date: Fri, 17 Aug 2018 03:48:25 +0000
Message-ID: <45176.c413749704@nixpkgs.nixlore.dev>
In-Reply-To: <45176@nixpkgs.nixlore.dev>
References: <45176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45176#issuecomment-413749704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45176&attempt_id=66f7ff93-d450-4553-987f-5a09535322cb)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/sbin/nsd-control
shrinking /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/sbin/nsd
gzipping man pages under /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/sbin
patching script interpreter paths in /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24
/nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24...
moving /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/sbin/* to /nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24/bin
/nix/store/z36sagwjvg8f7lqkbf72lia971m5nj3i-nsd-4.1.24
```
