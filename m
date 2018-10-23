From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: remove broken tag
Date: Tue, 23 Oct 2018 10:41:31 +0000
Message-ID: <48869.c432195310@nixpkgs.nixlore.dev>
In-Reply-To: <48869@nixpkgs.nixlore.dev>
References: <48869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48869#issuecomment-432195310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48869&attempt_id=ecf35c4e-8140-4f43-93a3-dcafe4d129cc)

Attempted: wlroots

Partial log (click to expand)
```
shrinking /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/bin/input-inhibitor
shrinking /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/bin/pointer-constraints
shrinking /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/bin/rotation
shrinking /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/bin/rootston
shrinking /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/bin/input-method
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/lib  /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples/bin
patching script interpreter paths in /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples
checking for references to /build in /nix/store/4j07znaad92amaq2s6qk2p2dr20k0rq8-wlroots-0.1-examples...
/nix/store/jsp0jx73z90b3rmlj88v168mmc171qj5-wlroots-0.1
```
