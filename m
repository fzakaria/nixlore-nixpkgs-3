From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: 0.8 -> 0.10
Date: Wed, 26 Sep 2018 19:13:30 +0000
Message-ID: <47403.c424836242@nixpkgs.nixlore.dev>
In-Reply-To: <47403@nixpkgs.nixlore.dev>
References: <47403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47403#issuecomment-424836242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47403&attempt_id=75b9d8fb-ed1f-4115-853c-7e28bed3fb60)

Attempted: include-what-you-use

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10
shrinking /nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10/bin/include-what-you-use
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10/bin
patching script interpreter paths in /nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10
/nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10/bin/fix_includes.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
/nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10/bin/iwyu_tool.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
checking for references to /build in /nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10...
/nix/store/qkn857fj75fyifikmyxqj85l37sy764n-include-what-you-use-0.10
```
