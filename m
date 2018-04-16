From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dante improvements
Date: Mon, 16 Apr 2018 13:00:49 +0000
Message-ID: <39005.c381590911@nixpkgs.nixlore.dev>
In-Reply-To: <39005@nixpkgs.nixlore.dev>
References: <39005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39005#issuecomment-381590911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39005&attempt_id=e24df3bb-1bfe-42a4-aeaf-b6557d64387c)

Attempted: dante

Partial log (click to expand)
```
shrinking /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/lib/libdsocks.so
shrinking /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/lib/libsocks.so.0.1.1
gzipping man pages under /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/lib  /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/bin  /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/sbin
patching script interpreter paths in /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2
/nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/bin/socksify: interpreter directive changed from "/bin/sh -" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh -"
checking for references to /build in /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2...
moving /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/sbin/* to /nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2/bin
/nix/store/izy08nfjja0v2pib2qx2p6gfbraramvb-dante-1.4.2
```
