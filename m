From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.5 -> 1.11.3
Date: Wed, 12 Sep 2018 13:45:34 +0000
Message-ID: <46573.c420653702@nixpkgs.nixlore.dev>
In-Reply-To: <46573@nixpkgs.nixlore.dev>
References: <46573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46573#issuecomment-420653702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46573&attempt_id=992db461-8324-40df-b97f-19ac7753315c)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/465g2lxzl9asczpbl3k6fgmrqqnawhds-kubernetes-1.11.3-man
checking for references to /build in /nix/store/465g2lxzl9asczpbl3k6fgmrqqnawhds-kubernetes-1.11.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/9rg029r9aqgzj4ciggqhcy5xsj87zb6f-kubernetes-1.11.3-pause
shrinking /nix/store/9rg029r9aqgzj4ciggqhcy5xsj87zb6f-kubernetes-1.11.3-pause/bin/pause
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rg029r9aqgzj4ciggqhcy5xsj87zb6f-kubernetes-1.11.3-pause/bin
patching script interpreter paths in /nix/store/9rg029r9aqgzj4ciggqhcy5xsj87zb6f-kubernetes-1.11.3-pause
checking for references to /build in /nix/store/9rg029r9aqgzj4ciggqhcy5xsj87zb6f-kubernetes-1.11.3-pause...
/nix/store/bzcvswk3asyf91a2rdqldx3mdihy7kgv-kubernetes-1.11.3
```
