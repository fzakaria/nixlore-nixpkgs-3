From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.37.1 -> 0.37.2
Date: Thu, 23 Aug 2018 22:45:48 +0000
Message-ID: <45518.c415594809@nixpkgs.nixlore.dev>
In-Reply-To: <45518@nixpkgs.nixlore.dev>
References: <45518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45518#issuecomment-415594809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45518&attempt_id=f5ec6096-e456-41b2-89f7-78ff3c0d6a6f)

Attempted: guitarix

Partial log (click to expand)
```
shrinking /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/lib/lv2/gx_amp.lv2/gx_amp.so
shrinking /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/lib/libgxwmm.so
shrinking /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/lib/libgxwmm.so.0.1
shrinking /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/lib/libgxw.so
shrinking /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/lib/libgxw.so.0.1
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/lib  /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3/bin
patching script interpreter paths in /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3
checking for references to /build in /nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3...
/nix/store/3vr95fgvb6gxpnws3aj07jw985an3gh9-guitarix-0.37.3
```
