From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.14 -> 1.1.15
Date: Mon, 26 Mar 2018 01:04:27 +0000
Message-ID: <37822.c376019204@nixpkgs.nixlore.dev>
In-Reply-To: <37822@nixpkgs.nixlore.dev>
References: <37822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37822#issuecomment-376019204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37822&attempt_id=3ce8bbf0-405a-424c-9184-e0c642300771)

Attempted: libmtp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/h6d9frvf25qqqbdidn0bvnf7bv2a44kp-libmtp-1.1.15-dev/lib
patching script interpreter paths in /nix/store/h6d9frvf25qqqbdidn0bvnf7bv2a44kp-libmtp-1.1.15-dev
checking for references to /build in /nix/store/h6d9frvf25qqqbdidn0bvnf7bv2a44kp-libmtp-1.1.15-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/l8pclsdjhak9bax6h0v8i65vxa3w30sz-libmtp-1.1.15
shrinking /nix/store/l8pclsdjhak9bax6h0v8i65vxa3w30sz-libmtp-1.1.15/lib/libmtp.so.9.4.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8pclsdjhak9bax6h0v8i65vxa3w30sz-libmtp-1.1.15/lib
patching script interpreter paths in /nix/store/l8pclsdjhak9bax6h0v8i65vxa3w30sz-libmtp-1.1.15
checking for references to /build in /nix/store/l8pclsdjhak9bax6h0v8i65vxa3w30sz-libmtp-1.1.15...
/nix/store/0yzi65q8v82hpkr7yhcrg0s245mddh6f-libmtp-1.1.15-bin
```
