From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bar: init at version 1.11.1
Date: Sun, 18 Mar 2018 01:26:06 +0000
Message-ID: <37035.c373965597@nixpkgs.nixlore.dev>
In-Reply-To: <37035@nixpkgs.nixlore.dev>
References: <37035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37035#issuecomment-373965597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37035&attempt_id=bd7da054-8bc8-4d17-b661-076ac24a9152)

Attempted: bar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bar-1.11.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1
shrinking /nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1/bin/bar
gzipping man pages under /nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1/bin
patching script interpreter paths in /nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1
checking for references to /build in /nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1...
/nix/store/irlsxzabsa6133vlwi6m0m15gmrlf5xg-bar-1.11.1
```
