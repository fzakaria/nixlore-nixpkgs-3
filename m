From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Implement graphicsmagick-imagemagick-compat
Date: Sat, 28 Apr 2018 05:35:45 +0000
Message-ID: <39130.c385142379@nixpkgs.nixlore.dev>
In-Reply-To: <39130@nixpkgs.nixlore.dev>
References: <39130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39130#issuecomment-385142379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39130&attempt_id=b38dd61e-7b64-45d1-8e53-e6dca9ae7360)

Attempted: graphicsmagick-imagemagick-compat, rivet

Partial log (click to expand)
```
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-buildplugin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-mkanalysis-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-mkhtml-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0/bin/.rivet-which-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0...
/nix/store/a6sxgjvqaa3kisrzdk6khfaa2xkxbc6q-graphicsmagick-imagemagick-compat-1.3.28
/nix/store/sf8v8mhp638r3gh9dv1smxhh9rkwmyr7-rivet-2.6.0
```
