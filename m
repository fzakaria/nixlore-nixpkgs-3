From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11.1
Date: Fri, 30 Mar 2018 19:22:57 +0000
Message-ID: <38146.c377601977@nixpkgs.nixlore.dev>
In-Reply-To: <38146@nixpkgs.nixlore.dev>
References: <38146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38146#issuecomment-377601977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38146&attempt_id=39c7b002-9bbb-401a-896c-4419760b0d5d)

Attempted: newsboat

Partial log (click to expand)
```
gzipping man pages under /nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/bin
patching script interpreter paths in /nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1
/nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ra2qpy5ff6x9brzrvyma9sn6yl4yjqd0-newsboat-2.11.1
```
