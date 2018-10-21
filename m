From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-session-ui: init at 4.5.1.10
Date: Sun, 21 Oct 2018 16:28:26 +0000
Message-ID: <48785.c431682903@nixpkgs.nixlore.dev>
In-Reply-To: <48785@nixpkgs.nixlore.dev>
References: <48785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48785#issuecomment-431682903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48785&attempt_id=17f38562-7249-479a-962c-f14353e5e614)

Attempted: deepin.dde-session-ui

Partial log (click to expand)
```
shrinking /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10/bin/lightdm-deepin-greeter
shrinking /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10/bin/dde-lock
shrinking /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10/bin/dde-shutdown
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10/lib  /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10/bin
patching script interpreter paths in /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10
checking for references to /build in /nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10...
postPatchMkspecs
postPatchMkspecs
/nix/store/ckl1drvdwbxy2gb2c8asa0a9y0hkmh5w-dde-session-ui-4.5.1.10
```
