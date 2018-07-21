From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.7.0 -> 1.7.1
Date: Sat, 21 Jul 2018 15:31:16 +0000
Message-ID: <43896.c406804101@nixpkgs.nixlore.dev>
In-Reply-To: <43896@nixpkgs.nixlore.dev>
References: <43896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43896#issuecomment-406804101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43896&attempt_id=b67e93a0-0dae-411c-9047-8f080d5150f7)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/lib/znc/awaynick.so
shrinking /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/lib/znc/admindebug.so
shrinking /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/lib/znc/fail2ban.so
gzipping man pages under /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/lib  /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/bin 
patching script interpreter paths in /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1
/nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-znc-1.7.1.drv-0 in /nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1...
/nix/store/7p44g9hp6ywb1zyavxxdmmiyqzi94mph-znc-1.7.1
```
