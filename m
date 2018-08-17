From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_4: 0.4.4 -> 0.4.6
Date: Fri, 17 Aug 2018 10:02:34 +0000
Message-ID: <45227.c413819147@nixpkgs.nixlore.dev>
In-Reply-To: <45227@nixpkgs.nixlore.dev>
References: <45227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45227#issuecomment-413819147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45227&attempt_id=6f3c36dd-8b28-459e-aa49-b99ddea84273)

Attempted: gegl_0_4

Partial log (click to expand)
```
shrinking /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/lib/gegl-0.4/gegl-common.so
shrinking /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/lib/gegl-0.4/gegl-core.so
shrinking /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/lib/libgegl-sc-0.4.so
shrinking /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/lib/libgegl-npd-0.4.so
shrinking /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/lib/libgegl-0.4.so.0.406.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/lib  /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6/bin
patching script interpreter paths in /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6
checking for references to /build in /nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6...
/nix/store/6p30pz61zvam3ahf3fb5jwvqy46sg8kd-gegl-0.4.6
```
