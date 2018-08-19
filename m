From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.9 -> 0.4.10
Date: Sun, 19 Aug 2018 20:54:44 +0000
Message-ID: <44749.c414155152@nixpkgs.nixlore.dev>
In-Reply-To: <44749@nixpkgs.nixlore.dev>
References: <44749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44749#issuecomment-414155152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44749&attempt_id=f12dd2a1-63b6-43d4-b521-55c458995539)

Attempted: libwps

Partial log (click to expand)
```
shrinking /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/bin/wks2csv
shrinking /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/bin/wps2text
shrinking /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/bin/wps2raw
shrinking /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/bin/wps2html
shrinking /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/lib/libwps-0.4.so.4.0.10
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/lib  /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10/bin
patching script interpreter paths in /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10
checking for references to /build in /nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10...
/nix/store/518xj2a62hp9nwmplc35hmdayw5jjax6-libwps-0.4.10
```
