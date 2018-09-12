From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: add $dev output
Date: Wed, 12 Sep 2018 05:30:10 +0000
Message-ID: <46558.c420517110@nixpkgs.nixlore.dev>
In-Reply-To: <46558@nixpkgs.nixlore.dev>
References: <46558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46558#issuecomment-420517110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46558&attempt_id=d122fc44-59e2-4f5a-968f-9eedb4276d9d)

Attempted: iproute

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0/lib  /nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0
checking for references to /build in /nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0...
moving /nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0/sbin/* to /nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/sxajnr5qmrp7hxv2dypr5naq6k7gzixy-iproute2-4.18.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sxajnr5qmrp7hxv2dypr5naq6k7gzixy-iproute2-4.18.0-dev
checking for references to /build in /nix/store/sxajnr5qmrp7hxv2dypr5naq6k7gzixy-iproute2-4.18.0-dev...
/nix/store/8qfz64a2xxy666lwk4zq7cm60dpssxd2-iproute2-4.18.0
```
