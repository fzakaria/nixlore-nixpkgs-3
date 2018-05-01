From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luafilesystem: 1.6.3 -> 1.7.0
Date: Tue, 01 May 2018 20:07:43 +0000
Message-ID: <39711.c385774853@nixpkgs.nixlore.dev>
In-Reply-To: <39711@nixpkgs.nixlore.dev>
References: <39711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39711#issuecomment-385774853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39711&attempt_id=ee057f3f-347a-4982-ab29-9b1f35d9e442)

Attempted: prosody, luakit

The following builds were skipped because they don't evaluate on x86_64-linux: luaPackags.luafilesystem

Partial log (click to expand)
```
Wrapping program /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10/bin/.luakit-wrapped
Wrapping program /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10/bin/luakit
shrinking RPATHs of ELF executables and libraries in /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10
shrinking /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10/share/luakit/luakit.so
shrinking /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10/bin/..luakit-wrapped-wrapped
gzipping man pages under /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10/bin
patching script interpreter paths in /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10
checking for references to /build in /nix/store/2vl9l40ngi8n32cjx67n68z05smnnvqp-luakit-2017.08.10...
```
