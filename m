From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: supports darwin
Date: Sun, 03 Jun 2018 20:14:05 +0000
Message-ID: <41421.c394188105@nixpkgs.nixlore.dev>
In-Reply-To: <41421@nixpkgs.nixlore.dev>
References: <41421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41421#issuecomment-394188105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41421&attempt_id=c780c489-3374-4610-9133-5ddd9300a84c)

Attempted: shadowsocks-libev

Partial log (click to expand)
```
shrinking /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/lib/libcork.so
shrinking /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/lib/libbloom.so
shrinking /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/lib/libshadowsocks-libev.so
shrinking /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/lib/libipset.so
gzipping man pages under /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/lib  /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0/bin
patching script interpreter paths in /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0
checking for references to /build in /nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0...
/nix/store/6srwwmkpyl0nbhsm6zri2rb7d8z986wx-shadowsocks-libev-3.2.0
```
