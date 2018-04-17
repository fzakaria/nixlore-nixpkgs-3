From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Tue, 17 Apr 2018 19:26:48 +0000
Message-ID: <39077.c382112621@nixpkgs.nixlore.dev>
In-Reply-To: <39077@nixpkgs.nixlore.dev>
References: <39077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39077#issuecomment-382112621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39077&attempt_id=0b434f95-c0de-4ff9-8c8a-491e8e1225bf)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/lib/libfreerdp-client2.so.2.0.0
shrinking /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/lib/libuwac0.so.0.0.1
shrinking /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/lib/libfreerdp2.so.2.0.0
shrinking /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/lib/libwinpr-tools2.so.2.0.0
shrinking /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/lib/libwinpr2.so.2.0.0
gzipping man pages under /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/lib  /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2/bin
patching script interpreter paths in /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2
checking for references to /build in /nix/store/3sdqmq694jh2bkf5szgbdbiwzcz3l47y-freerdp-2.0.0-rc2...
```
