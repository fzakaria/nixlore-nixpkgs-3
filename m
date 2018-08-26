From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sun, 26 Aug 2018 10:11:41 +0000
Message-ID: <45623.c416027726@nixpkgs.nixlore.dev>
In-Reply-To: <45623@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#issuecomment-416027726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45623&attempt_id=62c91708-f147-4180-bbdb-6ce82d28b8a6)

Attempted: xkbd

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xdxvj6a0w74n8jnazyar253n7b8ldwkd-xkbd-0.8.18
shrinking /nix/store/xdxvj6a0w74n8jnazyar253n7b8ldwkd-xkbd-0.8.18/bin/xkbd
gzipping man pages under /nix/store/xdxvj6a0w74n8jnazyar253n7b8ldwkd-xkbd-0.8.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdxvj6a0w74n8jnazyar253n7b8ldwkd-xkbd-0.8.18/bin
patching script interpreter paths in /nix/store/xdxvj6a0w74n8jnazyar253n7b8ldwkd-xkbd-0.8.18
checking for references to /build in /nix/store/xdxvj6a0w74n8jnazyar253n7b8ldwkd-xkbd-0.8.18...
```
