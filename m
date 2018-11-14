From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: Use fetchFromGitHub instead of fetchurl
Date: Wed, 14 Nov 2018 08:20:20 +0000
Message-ID: <48044.c438576452@nixpkgs.nixlore.dev>
In-Reply-To: <48044@nixpkgs.nixlore.dev>
References: <48044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48044#issuecomment-438576452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48044&attempt_id=9e89c610-1da7-4484-b553-8d6fccaa4885)

Attempted: pingtcp, shadowsocks-libev

Partial log (click to expand)
```
shrinking /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0/bin/ss-local
shrinking /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0/bin/ss-server
shrinking /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0/bin/ss-manager
gzipping man pages under /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0/lib  /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0/bin
patching script interpreter paths in /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0
checking for references to /build in /nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0...
/nix/store/ridyb7zgvgs9xijhw7rfbkpc2j8anmhp-pingtcp-0.0.3
/nix/store/nj33x9rh861y0pl4x5grcd9yawmr30lx-shadowsocks-libev-3.2.0
```
