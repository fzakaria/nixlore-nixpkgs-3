From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Mon, 29 Oct 2018 23:17:55 +0000
Message-ID: <47780.c434115850@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-434115850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=774e2fd5-5205-4d14-866d-2fd032ed5615)

Attempted: libvirt, docker

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd, networkmanager, strongswan

Partial log (click to expand)
```
cannot build derivation '/nix/store/cxw6pvr39yrr205rr4xh8q7iwc3fnjsj-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/m9jnb99li9vgc2sdh5s5fw4mag0hyh5a-top-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dmr9zb692ax62bywww08amjkcb0aznc1-sysctl-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2r4la86g7q22iw6g7vi6fsf10q3ibqh9-procps-1003.1-2008.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gj8bv9a1y0qd8wzv76wy8hnqm596vhjh-go-1.11.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/rqsqmxq6slffwfm6s5d7i8xmv7j8i3r7-parallel-20181022.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/8sfzp4j8brnas7qidlpa4i75jqp6z84l-govers-20150109-3b5f175.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0ybvn9xf8alfg996gh95gic04rm1aj8m-go-md2man-1.0.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1zr93n6644727pgmi7s831ljlc758ci7-docker-18.06.1-ce.drv': 9 dependencies couldn't be built
error: build of '/nix/store/1zr93n6644727pgmi7s831ljlc758ci7-docker-18.06.1-ce.drv', '/nix/store/jz5ldfc429js6j5ds9fdfjykm249nflg-libvirt-4.7.0.drv' failed
```
