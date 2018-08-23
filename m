From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.37.1 -> 0.37.2
Date: Thu, 23 Aug 2018 22:39:57 +0000
Message-ID: <45518.c415593651@nixpkgs.nixlore.dev>
In-Reply-To: <45518@nixpkgs.nixlore.dev>
References: <45518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45518#issuecomment-415593651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45518&attempt_id=5ea353fe-e34d-4e43-857e-e468933c4e8e)

Attempted: guitarix

Partial log (click to expand)
```
shrinking /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib/lv2/gx_echo.lv2/gx_echo_gui.so
shrinking /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib/lv2/gx_echo.lv2/gx_echo.so
shrinking /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib/libgxwmm.so
shrinking /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib/libgxwmm.so.0.1
shrinking /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib/libgxw.so
shrinking /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib/libgxw.so.0.1
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/lib  /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3/bin
patching script interpreter paths in /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3
checking for references to /build in /nix/store/s4pbzf1ayvh2y8n0plvd67kjpfxj8235-guitarix-0.37.3...
```
