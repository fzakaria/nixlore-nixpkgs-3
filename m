From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.prettytable: 0.7.1 -> 0.7.2
Date: Wed, 07 Nov 2018 16:09:24 +0000
Message-ID: <49675.c436677936@nixpkgs.nixlore.dev>
In-Reply-To: <49675@nixpkgs.nixlore.dev>
References: <49675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49675#issuecomment-436677936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49675&attempt_id=cfcde60f-b462-40f4-b40e-9457bc4ffedd)

Attempted: pythonPackages.prettytable, python3Packages.prettytable

Partial log (click to expand)
```

trying https://files.pythonhosted.org/packages/source/p/prettytable/prettytable-0.7.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 24784  100 24784    0     0  74876      0 --:--:-- --:--:-- --:--:-- 74876
fixed-output derivation produced path '/nix/store/gv08n8xwm1xcf63l4fdxlk6i3hhd86vf-prettytable-0.7.2.tar.gz' with sha256 hash '1ndckiniasacfqcdafzs04plskrcigk7vxprr2y34jmpkpf60m1d' instead of the expected hash '0diwsicwmiq2cpzpxri7cyl5fmsvicafw6nfqf6p6p322dji2g45'
cannot build derivation '/nix/store/bn83l83b4qzy5fmw62sdz6vjkmvyva2g-python2.7-prettytable-0.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gad5s3irp0cfx28la35gm9acp52r9y22-python3.7-prettytable-0.7.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bn83l83b4qzy5fmw62sdz6vjkmvyva2g-python2.7-prettytable-0.7.2.drv', '/nix/store/gad5s3irp0cfx28la35gm9acp52r9y22-python3.7-prettytable-0.7.2.drv' failed
```
