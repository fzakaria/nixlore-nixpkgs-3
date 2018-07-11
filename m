From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard: 2.1.0 -> 2.2.0
Date: Wed, 11 Jul 2018 07:37:31 +0000
Message-ID: <43325.c404074391@nixpkgs.nixlore.dev>
In-Reply-To: <43325@nixpkgs.nixlore.dev>
References: <43325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43325#issuecomment-404074391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43325&attempt_id=a3962d0c-3698-4a5b-ae75-11e3a4eef889)

Attempted: sshguard

Partial log (click to expand)
```
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-null: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-nft-sets: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-iptables: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-ipset: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-ipfw: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-ipfilter: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/libexec/sshg-fw-firewalld: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0...
moving /nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/sbin/* to /nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0/bin
/nix/store/y7m2d510p93zf2y90i9za00cwpp7m6wx-sshguard-2.2.0
```
