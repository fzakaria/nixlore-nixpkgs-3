From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libircclient: 1.9 -> 1.10
Date: Sat, 01 Sep 2018 21:29:03 +0000
Message-ID: <45821.c417888228@nixpkgs.nixlore.dev>
In-Reply-To: <45821@nixpkgs.nixlore.dev>
References: <45821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45821#issuecomment-417888228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45821&attempt_id=9b9f3ea4-4c3e-4a50-9339-2da8130f2c53)

Attempted: libircclient

Partial log (click to expand)
```
shrinking /nix/store/b3drrq5pnjdypfzvg3zvimrxs94cps2j-libircclient-1.10/lib/libircclient.so.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b3drrq5pnjdypfzvg3zvimrxs94cps2j-libircclient-1.10/lib
patching script interpreter paths in /nix/store/b3drrq5pnjdypfzvg3zvimrxs94cps2j-libircclient-1.10
checking for references to /build in /nix/store/b3drrq5pnjdypfzvg3zvimrxs94cps2j-libircclient-1.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/400kk4k2lclhdv79ihlnx0z7x6zbhff9-libircclient-1.10-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/400kk4k2lclhdv79ihlnx0z7x6zbhff9-libircclient-1.10-dev
checking for references to /build in /nix/store/400kk4k2lclhdv79ihlnx0z7x6zbhff9-libircclient-1.10-dev...
/nix/store/b3drrq5pnjdypfzvg3zvimrxs94cps2j-libircclient-1.10
```
