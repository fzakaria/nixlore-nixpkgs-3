From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 18.06.02 -> 18.05.08
Date: Wed, 20 Jun 2018 14:42:40 +0000
Message-ID: <42300.c398776334@nixpkgs.nixlore.dev>
In-Reply-To: <42300@nixpkgs.nixlore.dev>
References: <42300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42300#issuecomment-398776334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42300&attempt_id=2d329523-8700-493c-9f45-d4a67d3210a1)

Attempted: shotcut

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s5xklvf886smaqdp8vzixfhvi4njr7bm-shotcut-18.06.02
shrinking /nix/store/s5xklvf886smaqdp8vzixfhvi4njr7bm-shotcut-18.06.02/bin/.shotcut-wrapped
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5xklvf886smaqdp8vzixfhvi4njr7bm-shotcut-18.06.02/bin
patching script interpreter paths in /nix/store/s5xklvf886smaqdp8vzixfhvi4njr7bm-shotcut-18.06.02
checking for references to /build in /nix/store/s5xklvf886smaqdp8vzixfhvi4njr7bm-shotcut-18.06.02...
postPatchMkspecs
postPatchMkspecs
/nix/store/s5xklvf886smaqdp8vzixfhvi4njr7bm-shotcut-18.06.02
```
