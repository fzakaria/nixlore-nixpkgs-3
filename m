From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supervise: 1.3.0 -> 1.4.0
Date: Tue, 20 Feb 2018 20:00:24 +0000
Message-ID: <35233.c367100874@nixpkgs.nixlore.dev>
In-Reply-To: <35233@nixpkgs.nixlore.dev>
References: <35233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35233#issuecomment-367100874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35233&attempt_id=e26123b6-90f3-471a-acde-7629ba13053d)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0
shrinking /nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0/bin/unlinkwait
shrinking /nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0/bin/supervise
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0/bin
patching script interpreter paths in /nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0
checking for references to /build in /nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0...
/nix/store/l9jndwcyjbhamfmyxhr9wmggqh9nd7am-supervise-1.4.0
```
