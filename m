From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.6 -> 4.0.0
Date: Fri, 24 Aug 2018 18:06:11 +0000
Message-ID: <45592.c415837623@nixpkgs.nixlore.dev>
In-Reply-To: <45592@nixpkgs.nixlore.dev>
References: <45592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45592#issuecomment-415837623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45592&attempt_id=7a43272a-7821-428f-9daa-9159c3b542e9)

Attempted: gmsh

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/nar/12akvhm3fkxr9v2qjlpvx3wjb7nyccb0ap6rg5qxszp1cckyp13x.nar.xz': Error in the HTTP2 framing layer (16); retrying in 260 ms
cannot build derivation '/nix/store/648adrbgdfprrfalc0cinc7wl40b0jf4-liblapack-3.8.0.drv': 1 dependencies couldn't be built
building '/nix/store/r9xqcc2a5i99h44gfxr8610dwpjkzxgh-gmsh-4.0.0-source.tgz.drv'...

trying http://gmsh.info/src/gmsh-4.0.0-source.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 12.1M  100 12.1M    0     0  5435k      0  0:00:02  0:00:02 --:--:-- 5435k
cannot build derivation '/nix/store/q3yk5l3ky4v56r3s5q2x9x9f3mcw6hsi-gmsh-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q3yk5l3ky4v56r3s5q2x9x9f3mcw6hsi-gmsh-4.0.0.drv' failed
```
