From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-langserver: init at unstable-2018-03-05
Date: Mon, 12 Mar 2018 15:10:15 +0000
Message-ID: <36861.c372343708@nixpkgs.nixlore.dev>
In-Reply-To: <36861@nixpkgs.nixlore.dev>
References: <36861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36861#issuecomment-372343708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36861&attempt_id=3e45e248-9e37-4f5a-a4df-7ad1620136cb)

Attempted: go-langserver

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/85iy215v8h96gjlw4hd44shawfs3gcgx-go-langserver-unstable-2018-03-05-bin/bin
patching script interpreter paths in /nix/store/85iy215v8h96gjlw4hd44shawfs3gcgx-go-langserver-unstable-2018-03-05-bin
checking for references to /build in /nix/store/85iy215v8h96gjlw4hd44shawfs3gcgx-go-langserver-unstable-2018-03-05-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/j2dv6kxkaka4h879pzdg0mapan0srjhy-go-langserver-unstable-2018-03-05
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/j2dv6kxkaka4h879pzdg0mapan0srjhy-go-langserver-unstable-2018-03-05
/nix/store/j2dv6kxkaka4h879pzdg0mapan0srjhy-go-langserver-unstable-2018-03-05/share/go/src/github.com/sourcegraph/go-langserver/brew/generate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/j2dv6kxkaka4h879pzdg0mapan0srjhy-go-langserver-unstable-2018-03-05...
/nix/store/85iy215v8h96gjlw4hd44shawfs3gcgx-go-langserver-unstable-2018-03-05-bin
```
