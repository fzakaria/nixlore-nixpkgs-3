From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.7p1 -> 7.9p1
Date: Mon, 22 Oct 2018 09:54:57 +0000
Message-ID: <48784.c431790587@nixpkgs.nixlore.dev>
In-Reply-To: <48784@nixpkgs.nixlore.dev>
References: <48784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48784#issuecomment-431790587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48784&attempt_id=978292ad-9e8c-4fe5-a3cf-ea84ec7ecb63)

Attempted: openssh_hpn, openssh_gssapi

Partial log (click to expand)
```
shrinking /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1/bin/scp
shrinking /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1/bin/ssh
gzipping man pages under /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1/libexec  /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1/bin
patching script interpreter paths in /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1
/nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1...
/nix/store/98334qwvhachv21kf89gw777ad076x69-openssh-7.8p1
/nix/store/ccyys0mvdj9fqfv2p56ik4bvnhc4ydx6-openssh-7.9p1
```
