From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.12 -> 2.13
Date: Tue, 25 Sep 2018 20:09:09 +0000
Message-ID: <47359.c424483617@nixpkgs.nixlore.dev>
In-Reply-To: <47359@nixpkgs.nixlore.dev>
References: <47359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47359#issuecomment-424483617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47359&attempt_id=02fccbac-10de-4def-aa90-48333634c7ce)

Attempted: newsboat

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13/bin
patching script interpreter paths in /nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13
/nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13...
/nix/store/b17vrcsqzhrmddwphvblvl5lr0420pnk-newsboat-2.13
```
