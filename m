From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-session-manager: 1.20.1 -> 1.21.0
Date: Fri, 07 Sep 2018 00:15:49 +0000
Message-ID: <46239.c419280953@nixpkgs.nixlore.dev>
In-Reply-To: <46239@nixpkgs.nixlore.dev>
References: <46239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46239#issuecomment-419280953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46239&attempt_id=ff445c13-d2e1-48e8-8bc4-f4c93af966ae)

Attempted: mate.mate-session-manager

Partial log (click to expand)
```
shrinking /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0/bin/.mate-session-properties-wrapped
shrinking /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0/bin/.mate-session-save-wrapped
shrinking /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0/bin/.mate-session-inhibit-wrapped
gzipping man pages under /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0/bin
patching script interpreter paths in /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0
/nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0/bin/.mate-wm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0...
/nix/store/lkbzjyw05n7zqi91km6k4dsrmii6ljjb-mate-session-manager-1.21.0
```
