From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11
Date: Wed, 28 Mar 2018 10:00:05 +0000
Message-ID: <37979.c376831120@nixpkgs.nixlore.dev>
In-Reply-To: <37979@nixpkgs.nixlore.dev>
References: <37979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37979#issuecomment-376831120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37979&attempt_id=c6d23d2f-c168-4cd4-81be-08e207893d4d)

Attempted: newsboat

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11/bin
patching script interpreter paths in /nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11
/nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11...
/nix/store/l8cqldxa9f51mwkh28pgqp6pkrzb04qs-newsboat-2.11
```
