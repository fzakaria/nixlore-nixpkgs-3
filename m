From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11.1
Date: Fri, 30 Mar 2018 19:43:34 +0000
Message-ID: <38146.c377606107@nixpkgs.nixlore.dev>
In-Reply-To: <38146@nixpkgs.nixlore.dev>
References: <38146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38146#issuecomment-377606107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38146&attempt_id=a8003742-2b06-411a-9129-78e32ed6f5d6)

Attempted: newsboat

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1/bin
patching script interpreter paths in /nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1
/nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1...
/nix/store/qbaxna6iv81rs2sj07abm3gidp0a6707-newsboat-2.11.1
```
