From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.4.0 -> 3.4.1
Date: Sat, 27 Oct 2018 17:04:02 +0000
Message-ID: <49277.c433637648@nixpkgs.nixlore.dev>
In-Reply-To: <49277@nixpkgs.nixlore.dev>
References: <49277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49277#issuecomment-433637648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49277&attempt_id=17cc56d5-8f57-4ff4-b408-1ed0bcc6083c)

Attempted: todoman

Partial log (click to expand)
```
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 59381  100 59381    0     0   527k      0 --:--:-- --:--:-- --:--:--  527k

trying https://github.com/pimutils/todoman/commit/8c4bcc9fc96741bdbb544dac030d12393d46e453.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  3138    0  3138    0     0  29885      0 --:--:-- --:--:-- --:--:-- 29885
fixed-output derivation produced path '/nix/store/7662mqwihnfwnql2q0wbvk5fj3yp0761-8c4bcc9fc96741bdbb544dac030d12393d46e453.patch' with sha256 hash '12mskbp0d8p2lllkxm3m9wyy2hsbnz2qs297civsc3ly2l5bcrag' instead of the expected hash '1gic0avjalb3v81yidi8v4mx2cxw8gakz1m9gbq52jxc3qvkzd3r'
cannot build derivation '/nix/store/kzpasxi25r4sh2h4yp8knqpgjbdi87l5-todoman-3.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kzpasxi25r4sh2h4yp8knqpgjbdi87l5-todoman-3.4.1.drv' failed
```
