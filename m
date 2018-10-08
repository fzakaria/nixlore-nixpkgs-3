From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.06.0->18.10.0
Date: Mon, 08 Oct 2018 18:59:27 +0000
Message-ID: <48067.c427944109@nixpkgs.nixlore.dev>
In-Reply-To: <48067@nixpkgs.nixlore.dev>
References: <48067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48067#issuecomment-427944109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48067&attempt_id=88653a3e-776d-492b-bfd8-86241da6b76d)

Attempted: limesuite

Partial log (click to expand)
```

trying https://github.com/myriadrf/LimeSuite/archive/v18.10.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   128    0   128    0     0   1174      0 --:--:-- --:--:-- --:--:--  1174
100 5221k    0 5221k    0     0  3606k      0 --:--:--  0:00:01 --:--:-- 2953k
unpacking source archive /build/v18.10.0.tar.gz
fixed-output derivation produced path '/nix/store/6c5k5haag0niq76l4njj7a6ccdsfs3s5-source' with sha256 hash '0nbyvcdwvfvln1wic9qwb7y221v3jv454gp5v6ms9112a41zj46h' instead of the expected hash '0j3mxlvij2k6ib1d9jwzvilmqgm1h0q7wy9sf8a6bvidwlphvy25'
cannot build derivation '/nix/store/6nrki6a1zcrvc1xxzpd9kb4jkq4z5dxw-limesuite-18.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6nrki6a1zcrvc1xxzpd9kb4jkq4z5dxw-limesuite-18.10.0.drv' failed
```
