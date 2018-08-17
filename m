From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.12 -> 3.3.14
Date: Fri, 17 Aug 2018 16:01:54 +0000
Message-ID: <45272.c413911707@nixpkgs.nixlore.dev>
In-Reply-To: <45272@nixpkgs.nixlore.dev>
References: <45272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45272#issuecomment-413911707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45272&attempt_id=906c3941-763f-451e-904e-a0ec2031b3f7)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/bin/arangobench
shrinking /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/bin/arangoimp
shrinking /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/sbin/arangod
gzipping man pages under /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/bin  /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/sbin
patching script interpreter paths in /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14
checking for references to /build in /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14...
moving /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/sbin/* to /nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14/bin
/nix/store/wvr512kjd399b143pbh621ls738fgjrr-arangodb-3.3.14
```
