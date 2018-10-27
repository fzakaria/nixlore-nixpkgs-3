From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.4.0 -> 3.4.1
Date: Sat, 27 Oct 2018 17:01:36 +0000
Message-ID: <49277.c433637462@nixpkgs.nixlore.dev>
In-Reply-To: <49277@nixpkgs.nixlore.dev>
References: <49277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49277#issuecomment-433637462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49277&attempt_id=fa51b8c7-97fa-4516-942f-d3ddf37e0d09)

Attempted: todoman

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3138    0  3138    0     0  36488      0 --:--:-- --:--:-- --:--:-- 36917
fixed-output derivation produced path '/nix/store/7662mqwihnfwnql2q0wbvk5fj3yp0761-8c4bcc9fc96741bdbb544dac030d12393d46e453.patch' with sha256 hash '12mskbp0d8p2lllkxm3m9wyy2hsbnz2qs297civsc3ly2l5bcrag' instead of the expected hash '1gic0avjalb3v81yidi8v4mx2cxw8gakz1m9gbq52jxc3qvkzd3r'
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 59381  100 59381    0     0   241k      0 --:--:-- --:--:-- --:--:--  241k
cannot build derivation '/nix/store/6ps9zlvz46xw2mxarfbnw9yx2fmk57lf-todoman-3.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6ps9zlvz46xw2mxarfbnw9yx2fmk57lf-todoman-3.4.1.drv' failed
```
