From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterbridge: 1.7.1 -> 1.11.0
Date: Mon, 06 Aug 2018 11:02:38 +0000
Message-ID: <44547.c410671769@nixpkgs.nixlore.dev>
In-Reply-To: <44547@nixpkgs.nixlore.dev>
References: <44547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44547#issuecomment-410671769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44547&attempt_id=86469efa-2ed4-40c3-8dfe-a3b7917d94db)

Attempted: matterbridge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6ashmcvir45rl2pmsckrdjnzm7n7880p-matterbridge-1.11.0-bin
shrinking /nix/store/6ashmcvir45rl2pmsckrdjnzm7n7880p-matterbridge-1.11.0-bin/bin/matterbridge
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ashmcvir45rl2pmsckrdjnzm7n7880p-matterbridge-1.11.0-bin/bin
patching script interpreter paths in /nix/store/6ashmcvir45rl2pmsckrdjnzm7n7880p-matterbridge-1.11.0-bin
checking for references to /build in /nix/store/6ashmcvir45rl2pmsckrdjnzm7n7880p-matterbridge-1.11.0-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/6ashmcvir45rl2pmsckrdjnzm7n7880p-matterbridge-1.11.0-bin
```
