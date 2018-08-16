From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 0.5 -> 5.0
Date: Thu, 16 Aug 2018 10:43:46 +0000
Message-ID: <45099.c413502725@nixpkgs.nixlore.dev>
In-Reply-To: <45099@nixpkgs.nixlore.dev>
References: <45099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45099#issuecomment-413502725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45099&attempt_id=57b3115d-7521-425a-9a21-8684149086dc)

Attempted: granite, transporter, regextester, nasc

Partial log (click to expand)
```
shrinking /nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7/lib/libqalculatenasc.so
shrinking /nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7/bin/.nasc-wrapped
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7/lib  /nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7/bin
patching script interpreter paths in /nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7
checking for references to /build in /nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7...
/nix/store/akz2q37scrvs1n5fmf9n0lx91n8b728f-granite-5.0
/nix/store/ckk22g1q0v9gy7hqq8p6iafa9s039974-Transporter-1.3.3
/nix/store/pfhm4qaakgh5fakg5gf3gbn3d9wff2is-regextester-0.1.7
/nix/store/8i36ac900sm39nqz4rr30v62h6v0b3zq-nasc-0.4.7
```
