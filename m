From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.2 -> 2.3.2.1
Date: Wed, 11 Jul 2018 13:35:39 +0000
Message-ID: <43351.c404171523@nixpkgs.nixlore.dev>
In-Reply-To: <43351@nixpkgs.nixlore.dev>
References: <43351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43351#issuecomment-404171523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43351&attempt_id=6196c7ae-4680-4d5c-a2bf-b9ab49178b2b)

Attempted: dovecot

Partial log (click to expand)
```
shrinking /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/bin/doveconf
shrinking /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/bin/doveadm
gzipping man pages under /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/lib  /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/libexec  /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/bin  /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/sbin
patching script interpreter paths in /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1
/nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/libexec/dovecot/decode2text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1...
moving /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/sbin/* to /nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1/bin
/nix/store/vq888jrpnkg5r7av61sm387hggkrv4cj-dovecot-2.3.2.1
```
