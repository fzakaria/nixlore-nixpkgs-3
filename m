From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.prettytable: 0.7.1 -> 0.7.2
Date: Wed, 07 Nov 2018 16:09:49 +0000
Message-ID: <49675.c436678092@nixpkgs.nixlore.dev>
In-Reply-To: <49675@nixpkgs.nixlore.dev>
References: <49675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49675#issuecomment-436678092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49675&attempt_id=2492e070-73ac-49e0-b7ab-6b253c2c03a9)

Attempted: pythonPackages.prettytable, python3Packages.prettytable

Partial log (click to expand)
```

trying https://files.pythonhosted.org/packages/source/p/prettytable/prettytable-0.7.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 24784  100 24784    0     0   249k      0 --:--:-- --:--:-- --:--:--  249k
fixed-output derivation produced path '/nix/store/gv08n8xwm1xcf63l4fdxlk6i3hhd86vf-prettytable-0.7.2.tar.gz' with sha256 hash '1ndckiniasacfqcdafzs04plskrcigk7vxprr2y34jmpkpf60m1d' instead of the expected hash '0diwsicwmiq2cpzpxri7cyl5fmsvicafw6nfqf6p6p322dji2g45'
cannot build derivation '/nix/store/yhca10zixn2ihrd6fas96a8sij2f8icg-python2.7-prettytable-0.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4wb3sk9ivfsc3687c5qb64kxra1c290n-python3.7-prettytable-0.7.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4wb3sk9ivfsc3687c5qb64kxra1c290n-python3.7-prettytable-0.7.2.drv', '/nix/store/yhca10zixn2ihrd6fas96a8sij2f8icg-python2.7-prettytable-0.7.2.drv' failed
```
