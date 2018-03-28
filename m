From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11
Date: Wed, 28 Mar 2018 09:53:37 +0000
Message-ID: <37979.c376829233@nixpkgs.nixlore.dev>
In-Reply-To: <37979@nixpkgs.nixlore.dev>
References: <37979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37979#issuecomment-376829233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37979&attempt_id=1cb5f53e-cbf7-4c50-8a3a-f86ffcd6b39a)

Attempted: newsboat

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11/bin
patching script interpreter paths in /nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11
/nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11...
/nix/store/p626lgr683jh27wbd9h1s9lyw69a0517-newsboat-2.11
```
