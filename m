From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: 1.0.4 -> 1.0.5
Date: Mon, 03 Sep 2018 22:41:26 +0000
Message-ID: <46017.c418201316@nixpkgs.nixlore.dev>
In-Reply-To: <46017@nixpkgs.nixlore.dev>
References: <46017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46017#issuecomment-418201316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46017&attempt_id=ddc2f59a-4b35-4f3d-afc3-4833e8f096a0)

Attempted: masscan

Partial log (click to expand)
```
install -pDm755 bin/masscan /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5/bin/masscan
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5
shrinking /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5/bin/.masscan-wrapped
gzipping man pages under /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5/bin
patching script interpreter paths in /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5
checking for references to /build in /nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5...
/nix/store/1w4qbl2ibd94pc0srbzd2rnz5fmnw0iw-masscan-1.0.5
```
