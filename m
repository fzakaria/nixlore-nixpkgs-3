From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.11 -> 1.11.1
Date: Mon, 19 Nov 2018 14:02:49 +0000
Message-ID: <50725.c439902600@nixpkgs.nixlore.dev>
In-Reply-To: <50725@nixpkgs.nixlore.dev>
References: <50725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50725#issuecomment-439902600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50725&attempt_id=2ca0f0a2-2126-4602-8f0e-3baeaadcd3cf)

Attempted: jdupes

Partial log (click to expand)
```

trying https://github.com/jbruchon/jdupes/archive/v1.11.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124    0   124    0     0   1319      0 --:--:-- --:--:-- --:--:--  1319
100 71663    0 71663    0     0   411k      0 --:--:-- --:--:-- --:--:--  411k
unpacking source archive /build/v1.11.1.tar.gz
fixed-output derivation produced path '/nix/store/bld5mfjb82sc50xywm78927h388kc8w3-source' with sha256 hash '1yg7071lwl561s7r0qrnfx45z3ny8gjfrxpx0dbyhv3ywiac5kw8' instead of the expected hash '0biw6c1bxv7bf9s64ia96a3fcw353f2y1g59s0amm3l7vl720dfb'
cannot build derivation '/nix/store/aj20lkiipb19aknq9dy999ajh8grwzj3-jdupes-1.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/aj20lkiipb19aknq9dy999ajh8grwzj3-jdupes-1.11.1.drv' failed
```
