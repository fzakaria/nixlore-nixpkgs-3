From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.23 -> 4.1.24
Date: Fri, 17 Aug 2018 03:49:37 +0000
Message-ID: <45176.c413749874@nixpkgs.nixlore.dev>
In-Reply-To: <45176@nixpkgs.nixlore.dev>
References: <45176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45176#issuecomment-413749874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45176&attempt_id=a379a65e-086b-4296-babd-84129c374c89)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/sbin/nsd-checkconf
shrinking /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/sbin/nsd
gzipping man pages under /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/sbin
patching script interpreter paths in /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24
/nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24...
moving /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/sbin/* to /nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24/bin
/nix/store/35mayz4hxri755ywkzds8cibqz83k91f-nsd-4.1.24
```
