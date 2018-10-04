From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.14 -> 2.4.16
Date: Thu, 04 Oct 2018 06:41:20 +0000
Message-ID: <47852.c426902746@nixpkgs.nixlore.dev>
In-Reply-To: <47852@nixpkgs.nixlore.dev>
References: <47852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47852#issuecomment-426902746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47852&attempt_id=0eb8dfa3-12dd-481b-ab62-00be73957733)

Attempted: bzflag

Partial log (click to expand)
```
shrinking /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/lib/bzflag/airspawn.so
shrinking /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/bin/bzadmin
shrinking /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/bin/bzflag
shrinking /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/bin/bzfs
gzipping man pages under /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/lib  /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16/bin
patching script interpreter paths in /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16
checking for references to /build in /nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16...
/nix/store/qd8d59p832wrcdbk1x793mxbqy2c8ylf-bzflag-2.4.16
```
