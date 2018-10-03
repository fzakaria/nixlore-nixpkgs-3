From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.9.0 -> 0.10.0
Date: Wed, 03 Oct 2018 23:49:21 +0000
Message-ID: <47832.c426840052@nixpkgs.nixlore.dev>
In-Reply-To: <47832@nixpkgs.nixlore.dev>
References: <47832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47832#issuecomment-426840052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47832&attempt_id=8d7be09e-cd23-4053-a557-a874a5832b00)

Attempted: arrow-cpp

Partial log (click to expand)
```
-- Installing: /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0/lib/pkgconfig/arrow-python.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0
shrinking /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0/lib/libarrow_python.so.10.0.0
shrinking /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0/lib/libarrow.so.10.0.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0/lib
patching script interpreter paths in /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0
checking for references to /build in /nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0...
/nix/store/rmfwmnww0cf4lj1h4ax2r0wr50qpw7i9-arrow-cpp-0.10.0
```
