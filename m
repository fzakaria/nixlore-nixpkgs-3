From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: 2.6.0 -> 2.6.0 [stable backport]
Date: Thu, 29 Mar 2018 23:33:29 +0000
Message-ID: <38085.c377403528@nixpkgs.nixlore.dev>
In-Reply-To: <38085@nixpkgs.nixlore.dev>
References: <38085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38085#issuecomment-377403528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38085&attempt_id=20f13265-f5b8-4c26-bc56-a1b0dae9909e)

Attempted: rivet

Partial log (click to expand)
```
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-mkhtml-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/bin/python"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/bin/python"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-buildplugin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-findid-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/bin/python"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-config-wrapped: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.make-plots-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/bin/python"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-cmphistos-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/bin/python"
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0/bin/.rivet-which-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nx3jw576gqw01iiijgsav39w2qa4cni2-python-2.7.14/bin/python"
checking for references to /build in /nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0...
/nix/store/2nbh0i5hv63r13hb8pygxirz0fvcb4rz-rivet-2.6.0
```
