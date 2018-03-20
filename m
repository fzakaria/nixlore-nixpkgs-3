From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve: patch for nix 2.0
Date: Tue, 20 Mar 2018 16:13:11 +0000
Message-ID: <37459.c374658064@nixpkgs.nixlore.dev>
In-Reply-To: <37459@nixpkgs.nixlore.dev>
References: <37459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37459#issuecomment-374658064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37459&attempt_id=bb46481c-82aa-44d5-a0f1-16db054946fc)

Attempted: nix-serve

Partial log (click to expand)
```
copying path '/nix/store/8cdhjfy03xc3xlr5azc39fswv2318q53-perl-Starman-0.4014' from 'https://cache.nixos.org'...

trying https://github.com/edolstra/nix-serve/pull/8.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   142    0   142    0     0    986      0 --:--:-- --:--:-- --:--:--   979
100  1878    0  1878    0     0   4558      0 --:--:-- --:--:-- --:--:--  4558
output path '/nix/store/jv70kw2iapsm8ri00mqnlbid4p2dxrpp-8.patch' has sha256 hash '0099862bnp3khkbs0zx7719hhbwhk0vs5jrqpx7bkqifamfvws7n' when '1hg066k1f05qk2x4q7y95v4kpfwl2vjlpcm9mpr09znyj5qpk8qn' was expected
cannot build derivation '/nix/store/pp2g3pggl2677yiyl72mrwwsawm24f0b-nix-serve-0.2-7e09caa.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pp2g3pggl2677yiyl72mrwwsawm24f0b-nix-serve-0.2-7e09caa.drv' failed
```
