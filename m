From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update shadowsocks-libuv and add shadowsocks service
Date: Fri, 13 Apr 2018 10:53:50 +0000
Message-ID: <38896.c381100014@nixpkgs.nixlore.dev>
In-Reply-To: <38896@nixpkgs.nixlore.dev>
References: <38896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38896#issuecomment-381100014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38896&attempt_id=4a9788cb-5641-4eb5-889e-05e383004e46)

Attempted: shadowsocks-libev

Partial log (click to expand)
```
shrinking /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/bin/ss-local
shrinking /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/bin/ss-redir
shrinking /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/bin/ss-tunnel
shrinking /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/bin/ss-server
gzipping man pages under /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/lib  /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3/bin
patching script interpreter paths in /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3
checking for references to /build in /nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3...
/nix/store/86p6wjn1p34dkhjlz9311p9xx7wki4j6-shadowsocks-libev-3.1.3
```
