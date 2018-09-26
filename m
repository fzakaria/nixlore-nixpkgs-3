From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neap: init at 0.7.2
Date: Wed, 26 Sep 2018 15:45:14 +0000
Message-ID: <47393.c424765448@nixpkgs.nixlore.dev>
In-Reply-To: <47393@nixpkgs.nixlore.dev>
References: <47393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47393#issuecomment-424765448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47393&attempt_id=ad691d57-e543-4867-ae84-4b4bd92d23d5)

Attempted: neap

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2
gzipping man pages under /nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2/bin
patching script interpreter paths in /nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2
/nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2/bin/neap: interpreter directive changed from "/usr/bin/python2" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2...
wrapping `/nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2/bin/neap'...
/nix/store/0s6njc0k508lkv08rzzkn9srh1w1fxky-neap-0.7.2
```
