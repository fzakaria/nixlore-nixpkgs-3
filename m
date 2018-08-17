From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.54 -> 0.1.56
Date: Fri, 17 Aug 2018 14:11:50 +0000
Message-ID: <45265.c413878607@nixpkgs.nixlore.dev>
In-Reply-To: <45265@nixpkgs.nixlore.dev>
References: <45265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45265#issuecomment-413878607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45265&attempt_id=f7580968-167b-416e-9992-13c350e254d7)

Attempted: gegl_0_4

Partial log (click to expand)
```
shrinking /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/lib/gegl-0.4/gegl-common.so
shrinking /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/lib/gegl-0.4/gegl-core.so
shrinking /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/lib/libgegl-sc-0.4.so
shrinking /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/lib/libgegl-npd-0.4.so
shrinking /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/lib/libgegl-0.4.so.0.406.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/lib  /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6/bin
patching script interpreter paths in /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6
checking for references to /build in /nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6...
/nix/store/kfn4xjzrg0d0zdpv3z6r9403jf264mib-gegl-0.4.6
```
