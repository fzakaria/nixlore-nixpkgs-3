From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11
Date: Wed, 28 Mar 2018 09:45:38 +0000
Message-ID: <37979.c376827075@nixpkgs.nixlore.dev>
In-Reply-To: <37979@nixpkgs.nixlore.dev>
References: <37979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37979#issuecomment-376827075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37979&attempt_id=5b888077-ae9f-4acd-b41a-c9bdcee8356c)

Attempted: newsboat

Partial log (click to expand)
```
gzipping man pages under /nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/bin
patching script interpreter paths in /nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11
/nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/l99w8rcp0yn35ylbw780vh1hb5336gys-newsboat-2.11
```
