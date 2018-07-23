From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] gitea: 1.3.3 -> 1.4.3 (security + bug fixes)
Date: Mon, 23 Jul 2018 11:03:25 +0000
Message-ID: <44005.c407020333@nixpkgs.nixlore.dev>
In-Reply-To: <44005@nixpkgs.nixlore.dev>
References: <44005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44005#issuecomment-407020333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44005&attempt_id=258c0ef5-8741-47d1-8896-d6098fe7d58f)

Attempted: gitea

Partial log (click to expand)
```
checking for references to /build in /nix/store/9ycw67lapjj2mi19izy372a92pxnwpa5-gitea-1.4.3-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/v8dz59rk5i9q2xbdzawfrcxccy35y3zc-gitea-1.4.3
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/v8dz59rk5i9q2xbdzawfrcxccy35y3zc-gitea-1.4.3
checking for references to /build in /nix/store/v8dz59rk5i9q2xbdzawfrcxccy35y3zc-gitea-1.4.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/da3iwda0wc2iwbhmc2ydp3hnwil5w3v8-gitea-1.4.3-data
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/da3iwda0wc2iwbhmc2ydp3hnwil5w3v8-gitea-1.4.3-data
checking for references to /build in /nix/store/da3iwda0wc2iwbhmc2ydp3hnwil5w3v8-gitea-1.4.3-data...
/nix/store/9ycw67lapjj2mi19izy372a92pxnwpa5-gitea-1.4.3-bin
```
