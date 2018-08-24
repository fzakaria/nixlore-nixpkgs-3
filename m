From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.6 -> 4.0.0
Date: Fri, 24 Aug 2018 17:37:56 +0000
Message-ID: <45592.c415829737@nixpkgs.nixlore.dev>
In-Reply-To: <45592@nixpkgs.nixlore.dev>
References: <45592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45592#issuecomment-415829737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45592&attempt_id=64484d54-c928-454a-b1f3-dbe7132c58b5)

Attempted: gmsh

Partial log (click to expand)
```
cannot build derivation '/nix/store/1lb4qgdinwli0m6zc1bsf75amdp6qdfk-liblapack-3.8.0.drv': 1 dependencies couldn't be built
warning: unable to download 'https://cache.nixos.org/nar/0cg3x6na4ajl6z54gxbywxq2xkniy7138cylfsaprzqa32chxaai.nar.xz': Error in the HTTP2 framing layer (16); retrying in 347 ms
building '/nix/store/9ipdwrx6gc345a3y4lwpxgb7akg5g4mx-gmsh-4.0.0-source.tgz.drv'...

trying http://gmsh.info/src/gmsh-4.0.0-source.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 12.1M  100 12.1M    0     0  8023k      0  0:00:01  0:00:01 --:--:-- 8023k
cannot build derivation '/nix/store/dqwpc69l2fsq2k13kw6vdkqkpf1s0sms-gmsh-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dqwpc69l2fsq2k13kw6vdkqkpf1s0sms-gmsh-4.0.0.drv' failed
```
