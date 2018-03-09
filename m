From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soxr: 0.1.2 -> 0.1.3
Date: Fri, 09 Mar 2018 21:40:18 +0000
Message-ID: <36695.c371952860@nixpkgs.nixlore.dev>
In-Reply-To: <36695@nixpkgs.nixlore.dev>
References: <36695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36695#issuecomment-371952860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36695&attempt_id=7412df5f-7766-4282-b52a-5af7893579a6)

Partial log (click to expand)
```
shrinking /nix/store/3zpskqp7957dhlba8b9p2l8jwhfp78jr-soxr-0.1.3/lib/libsoxr.so.0.1.2
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zpskqp7957dhlba8b9p2l8jwhfp78jr-soxr-0.1.3/lib
patching script interpreter paths in /nix/store/3zpskqp7957dhlba8b9p2l8jwhfp78jr-soxr-0.1.3
checking for references to /build in /nix/store/3zpskqp7957dhlba8b9p2l8jwhfp78jr-soxr-0.1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/n2lhhx2y898ra1c8h65njazfis310wbs-soxr-0.1.3-doc
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/n2lhhx2y898ra1c8h65njazfis310wbs-soxr-0.1.3-doc
checking for references to /build in /nix/store/n2lhhx2y898ra1c8h65njazfis310wbs-soxr-0.1.3-doc...
/nix/store/3zpskqp7957dhlba8b9p2l8jwhfp78jr-soxr-0.1.3
```
