From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc packages: Fewer cross attrs
Date: Thu, 10 May 2018 06:49:18 +0000
Message-ID: <40276.c387968223@nixpkgs.nixlore.dev>
In-Reply-To: <40276@nixpkgs.nixlore.dev>
References: <40276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40276#issuecomment-387968223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40276&attempt_id=2d105a1b-e6f6-4e81-90b2-d04f4611067c)

Attempted: cscope, fossil, yacas

Partial log (click to expand)
```
building '/nix/store/4ydd32yjhw94ig1bcwh86vafg4d7bzqf-v1.6.1.tar.gz.drv'...

trying https://github.com/grzegorzmazur/yacas/archive/v1.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0   1175      0 --:--:-- --:--:-- --:--:--  1165
100 2549k  100 2549k    0     0   9.9M      0 --:--:-- --:--:-- --:--:--  9.9M
fixed-output derivation produced path '/nix/store/6i0g458rib3mycximbpcfx595lsj8mp9-v1.6.1.tar.gz' with sha256 hash '1rasamszhpl09mf80cm8n6g3xhnnxxrp15h4s6lp1vavf17kk53b' instead of the expected hash '1dmafm3w0lm5w211nwkfzaid1rvvmgskz7k4500pjhgdczx5sd78'
cannot build derivation '/nix/store/n3yrza006p9gsy1yxh4mqdwpvqcd6836-yacas-1.6.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n3yrza006p9gsy1yxh4mqdwpvqcd6836-yacas-1.6.1.drv' failed
```
