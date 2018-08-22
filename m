From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.2 -> 5.2.3
Date: Wed, 22 Aug 2018 22:05:38 +0000
Message-ID: <45486.c415196971@nixpkgs.nixlore.dev>
In-Reply-To: <45486@nixpkgs.nixlore.dev>
References: <45486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45486#issuecomment-415196971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45486&attempt_id=7b5cb0a0-90f4-49be-a6ae-a37bdddaf48f)

Attempted: grafana

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin
shrinking /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin/bin/build
shrinking /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin/bin/grafana-server
shrinking /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin/bin/grafana-cli
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin/bin
patching script interpreter paths in /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin
checking for references to /build in /nix/store/dc8xyqrzdlm9vq6af3ypjjci75k4sc0f-grafana-5.2.3-bin...
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
```
