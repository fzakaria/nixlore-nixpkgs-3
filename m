From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-2fa: Init at 1.1.0
Date: Wed, 26 Sep 2018 09:34:27 +0000
Message-ID: <47384.c424650554@nixpkgs.nixlore.dev>
In-Reply-To: <47384@nixpkgs.nixlore.dev>
References: <47384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47384#issuecomment-424650554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47384&attempt_id=f113b289-ebf4-4415-8e54-03b27372e317)

Attempted: go-2fa

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9jajrfkmv38vf12nc1p4j5989k6jksd3-2fa-1.1.0-bin
shrinking /nix/store/9jajrfkmv38vf12nc1p4j5989k6jksd3-2fa-1.1.0-bin/bin/2fa
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jajrfkmv38vf12nc1p4j5989k6jksd3-2fa-1.1.0-bin/bin
patching script interpreter paths in /nix/store/9jajrfkmv38vf12nc1p4j5989k6jksd3-2fa-1.1.0-bin
checking for references to /build in /nix/store/9jajrfkmv38vf12nc1p4j5989k6jksd3-2fa-1.1.0-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/9jajrfkmv38vf12nc1p4j5989k6jksd3-2fa-1.1.0-bin
```
