From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-power-manager: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 11:43:56 +0000
Message-ID: <37990.c376857247@nixpkgs.nixlore.dev>
In-Reply-To: <37990@nixpkgs.nixlore.dev>
References: <37990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37990#issuecomment-376857247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37990&attempt_id=cd75675f-bc76-4630-8587-217a8e4dbe05)

Attempted: mate.mate-power-manager

Partial log (click to expand)
```
shrinking /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/sbin/mate-power-backlight-helper
shrinking /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/libexec/.mate-inhibit-applet-wrapped
shrinking /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/libexec/.mate-brightness-applet-wrapped
gzipping man pages under /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/libexec  /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/bin  /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/sbin
patching script interpreter paths in /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1
checking for references to /build in /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1...
moving /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/sbin/* to /nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1/bin
/nix/store/72z5rh6h4884v5zvr9f6mdvpk2myink3-mate-power-manager-1.20.1
```
