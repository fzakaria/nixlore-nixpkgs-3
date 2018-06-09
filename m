From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard-go: 0.0.20180519 -> 0.0.20180531
Date: Sat, 09 Jun 2018 03:58:16 +0000
Message-ID: <41735.c395937527@nixpkgs.nixlore.dev>
In-Reply-To: <41735@nixpkgs.nixlore.dev>
References: <41735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41735#issuecomment-395937527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41735&attempt_id=d56c6f89-eab5-4da3-9c27-aa9612b02260)

Attempted: wireguard-go

Partial log (click to expand)
```
/private/tmp/nix-build-wireguard-go-0.0.20180531.drv-0/go /private/tmp/nix-build-wireguard-go-0.0.20180531.drv-0
/private/tmp/nix-build-wireguard-go-0.0.20180531.drv-0
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nb49q8sja1gfd0x7ps34a3i8yin23fd5-wireguard-go-0.0.20180531-bin/bin
patching script interpreter paths in /nix/store/nb49q8sja1gfd0x7ps34a3i8yin23fd5-wireguard-go-0.0.20180531-bin
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/fyhgv1rpg4q0q9n9f96g1z1220yl7823-wireguard-go-0.0.20180531
/nix/store/fyhgv1rpg4q0q9n9f96g1z1220yl7823-wireguard-go-0.0.20180531/share/go/src/git.zx2c4.com/wireguard-go/tests/netns.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/nb49q8sja1gfd0x7ps34a3i8yin23fd5-wireguard-go-0.0.20180531-bin
```
