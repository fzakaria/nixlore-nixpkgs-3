From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 18.09: kubernetes: 1.10.5 -> 1.11.3
Date: Thu, 13 Sep 2018 09:59:32 +0000
Message-ID: <46598.c420952519@nixpkgs.nixlore.dev>
In-Reply-To: <46598@nixpkgs.nixlore.dev>
References: <46598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46598#issuecomment-420952519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46598&attempt_id=c380de73-2544-4e46-becb-f684cfd96c4a)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i5w820lfd497a9rqnvc0knxpn6hmr2dq-kubernetes-1.11.3-man
checking for references to /build in /nix/store/i5w820lfd497a9rqnvc0knxpn6hmr2dq-kubernetes-1.11.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/a5v8gif40f1z0qgyamaal6x7hjpb30zs-kubernetes-1.11.3-pause
shrinking /nix/store/a5v8gif40f1z0qgyamaal6x7hjpb30zs-kubernetes-1.11.3-pause/bin/pause
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5v8gif40f1z0qgyamaal6x7hjpb30zs-kubernetes-1.11.3-pause/bin
patching script interpreter paths in /nix/store/a5v8gif40f1z0qgyamaal6x7hjpb30zs-kubernetes-1.11.3-pause
checking for references to /build in /nix/store/a5v8gif40f1z0qgyamaal6x7hjpb30zs-kubernetes-1.11.3-pause...
/nix/store/irvqqh8jxi7lj4637i7wj7rawdna0n77-kubernetes-1.11.3
```
