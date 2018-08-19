From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.9 -> 0.4.10
Date: Sun, 19 Aug 2018 20:43:41 +0000
Message-ID: <44749.c414154486@nixpkgs.nixlore.dev>
In-Reply-To: <44749@nixpkgs.nixlore.dev>
References: <44749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44749#issuecomment-414154486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44749&attempt_id=ddd99cfe-c9fb-4216-81c6-f94d2932bf5a)

Attempted: libwps

Partial log (click to expand)
```
/nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10
shrinking /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/bin/wps2html
shrinking /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/bin/wks2text
shrinking /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/bin/wks2raw
shrinking /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/bin/wks2csv
shrinking /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/lib/libwps-0.4.so.4.0.10
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/lib  /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10/bin
patching script interpreter paths in /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10
checking for references to /build in /nix/store/6gmysgbnq9nhsznfgihc0nxv9hmb44f1-libwps-0.4.10...
```
