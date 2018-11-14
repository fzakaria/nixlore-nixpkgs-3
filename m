From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: Use fetchFromGitHub instead of fetchurl
Date: Wed, 14 Nov 2018 08:18:31 +0000
Message-ID: <48044.c438575974@nixpkgs.nixlore.dev>
In-Reply-To: <48044@nixpkgs.nixlore.dev>
References: <48044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48044#issuecomment-438575974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48044&attempt_id=8a1c22a8-6656-478f-9f70-bb65126c877f)

Attempted: pingtcp, shadowsocks-libev

Partial log (click to expand)
```
shrinking /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0/bin/ss-manager
shrinking /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0/bin/ss-local
shrinking /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0/bin/ss-server
gzipping man pages under /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0/lib  /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0/bin
patching script interpreter paths in /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0
checking for references to /build in /nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0...
/nix/store/98biy5xqfms4dlp2jq9j4i455rhj5mfg-pingtcp-0.0.3
/nix/store/q122zzqfwfd86rydwkfjl37dlck3xlbx-shadowsocks-libev-3.2.0
```
