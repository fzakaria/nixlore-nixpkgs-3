From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: 2.6.7 -> 2.6.8
Date: Wed, 06 Jun 2018 11:46:14 +0000
Message-ID: <41565.c395040375@nixpkgs.nixlore.dev>
In-Reply-To: <41565@nixpkgs.nixlore.dev>
References: <41565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41565#issuecomment-395040375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41565&attempt_id=4ff58e14-4116-4340-8357-7a79e2bdf0d2)

Attempted: fvwm

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/libexec  /nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/bin
patching script interpreter paths in /nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8
/nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/libexec/fvwm/2.6.8/FvwmTile: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/libexec/fvwm/2.6.8/FvwmCascade: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/libexec/fvwm/2.6.8/FvwmTalk: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/bin/fvwm-bug: interpreter directive changed from "/bin/sh -" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh -"
/nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8/bin/fvwm-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8...
/nix/store/jjv0s5pgid3mw4hp6zjf3ix4ymarr2f1-fvwm-2.6.8
```
