From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: supports darwin
Date: Sun, 03 Jun 2018 20:19:43 +0000
Message-ID: <41421.c394188472@nixpkgs.nixlore.dev>
In-Reply-To: <41421@nixpkgs.nixlore.dev>
References: <41421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41421#issuecomment-394188472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41421&attempt_id=530eca76-849a-4bc9-b663-9b9688c3f012)

Attempted: shadowsocks-libev

Partial log (click to expand)
```
shrinking /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/bin/ss-local
shrinking /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/bin/ss-redir
shrinking /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/bin/ss-tunnel
shrinking /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/bin/ss-server
gzipping man pages under /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/lib  /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0/bin
patching script interpreter paths in /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0
checking for references to /build in /nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0...
/nix/store/imkrm01kyr42c9d0l77sd0rsa9a67yvm-shadowsocks-libev-3.2.0
```
