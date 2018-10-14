From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 19:01:26 +0000
Message-ID: <48288.c429652489@nixpkgs.nixlore.dev>
In-Reply-To: <48288@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#issuecomment-429652489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48288&attempt_id=eb40855e-a234-4aaf-bb16-f2c0cc677ca4)

Attempted: cedille

Partial log (click to expand)
```

trying https://github.com/cedille/cedille/archive/v1.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   123    0   123    0     0    247      0 --:--:-- --:--:-- --:--:--   247
100 1892k    0 1892k    0     0  1074k      0 --:--:--  0:00:01 --:--:-- 3724k
unpacking source archive /private/tmp/nix-build-source.drv-0/v1.0.0.tar.gz
fixed-output derivation produced path '/nix/store/3zp53g8817gc224ydbwjd1xy26cs771n-source' with sha256 hash '0csbi1mp72na5j5ymy2fhkn6bcyxp443dxwl1aphcq4inwy0r95g' instead of the expected hash '08c2vgg8i6l3ws7hd5gsj89mki36lxm7x7s8hi1qa5gllq04a832'
cannot build derivation '/nix/store/d2f78hp4z3ydysyhgpqg46iw5g88nbgx-cedille-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d2f78hp4z3ydysyhgpqg46iw5g88nbgx-cedille-1.0.0.drv' failed
```
