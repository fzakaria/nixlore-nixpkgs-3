From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: enable all features
Date: Thu, 13 Sep 2018 10:58:16 +0000
Message-ID: <46600.c420967843@nixpkgs.nixlore.dev>
In-Reply-To: <46600@nixpkgs.nixlore.dev>
References: <46600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46600#issuecomment-420967843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46600&attempt_id=ff077e89-b55a-4b61-9260-4fa43cb00be3)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qpf0yiqdqd86952l9vkl8md16w368f5n-wolfssl-3.15.3-doc
checking for references to /build in /nix/store/qpf0yiqdqd86952l9vkl8md16w368f5n-wolfssl-3.15.3-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/lrb29xqdcc0m3azlg3ll0pg1fd0cvkrz-wolfssl-3.15.3-lib
shrinking /nix/store/lrb29xqdcc0m3azlg3ll0pg1fd0cvkrz-wolfssl-3.15.3-lib/lib/libwolfssl.so.18.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrb29xqdcc0m3azlg3ll0pg1fd0cvkrz-wolfssl-3.15.3-lib/lib
patching script interpreter paths in /nix/store/lrb29xqdcc0m3azlg3ll0pg1fd0cvkrz-wolfssl-3.15.3-lib
checking for references to /build in /nix/store/lrb29xqdcc0m3azlg3ll0pg1fd0cvkrz-wolfssl-3.15.3-lib...
/nix/store/6pl0n8lj83zsr2nvy1swpfm0sid8m2z3-wolfssl-3.15.3
```
