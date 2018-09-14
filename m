From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 1.14 -> 1.17
Date: Fri, 14 Sep 2018 12:54:33 +0000
Message-ID: <46645.c421349375@nixpkgs.nixlore.dev>
In-Reply-To: <46645@nixpkgs.nixlore.dev>
References: <46645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46645#issuecomment-421349375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46645&attempt_id=7349189f-e0a7-41c0-83bc-956f07993951)

Attempted: scaleway-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hzcmzw4nivhqynvshklm3s39y57pwylj-scaleway-cli-1.17-bin
shrinking /nix/store/hzcmzw4nivhqynvshklm3s39y57pwylj-scaleway-cli-1.17-bin/bin/scw
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hzcmzw4nivhqynvshklm3s39y57pwylj-scaleway-cli-1.17-bin/bin
patching script interpreter paths in /nix/store/hzcmzw4nivhqynvshklm3s39y57pwylj-scaleway-cli-1.17-bin
checking for references to /build in /nix/store/hzcmzw4nivhqynvshklm3s39y57pwylj-scaleway-cli-1.17-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/hzcmzw4nivhqynvshklm3s39y57pwylj-scaleway-cli-1.17-bin
```
