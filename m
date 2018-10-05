From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.8.0 -> 2.8.1
Date: Fri, 05 Oct 2018 13:31:27 +0000
Message-ID: <47857.c427366878@nixpkgs.nixlore.dev>
In-Reply-To: <47857@nixpkgs.nixlore.dev>
References: <47857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47857#issuecomment-427366878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47857&attempt_id=b5b6d4e4-dc28-42ab-a9d5-567d3b494ef3)

Attempted: sec

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1
gzipping man pages under /nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1/bin
patching script interpreter paths in /nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1
/nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/qadiwdmbvnrkfynqh4qc1204mc0cjd2a-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1...
/nix/store/wbr9ayrjarsdphslr8x595dah461w6cy-sec-2.8.1
```
