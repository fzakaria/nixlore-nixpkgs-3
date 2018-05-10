From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc packages: Fewer cross attrs
Date: Thu, 10 May 2018 06:49:09 +0000
Message-ID: <40276.c387968201@nixpkgs.nixlore.dev>
In-Reply-To: <40276@nixpkgs.nixlore.dev>
References: <40276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40276#issuecomment-387968201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40276&attempt_id=6629f1c3-44fb-4456-98e4-6bcc036aec2a)

Attempted: cscope, fossil, yacas

Partial log (click to expand)
```
building '/nix/store/gnn3rgr7ydxw556gpzh53f6s06pd5lgr-v1.6.1.tar.gz.drv'...

trying https://github.com/grzegorzmazur/yacas/archive/v1.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0    236      0 --:--:-- --:--:-- --:--:--   236
100 2549k    0 2549k    0     0   718k      0 --:--:--  0:00:03 --:--:--  969k
fixed-output derivation produced path '/nix/store/6i0g458rib3mycximbpcfx595lsj8mp9-v1.6.1.tar.gz' with sha256 hash '1rasamszhpl09mf80cm8n6g3xhnnxxrp15h4s6lp1vavf17kk53b' instead of the expected hash '1dmafm3w0lm5w211nwkfzaid1rvvmgskz7k4500pjhgdczx5sd78'
cannot build derivation '/nix/store/ddli32lp16m8nqc2dn1yi77fl9cqg6wi-yacas-1.6.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ddli32lp16m8nqc2dn1yi77fl9cqg6wi-yacas-1.6.1.drv' failed
```
