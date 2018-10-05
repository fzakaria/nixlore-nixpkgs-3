From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-6 -> 7.0.8-12
Date: Fri, 05 Oct 2018 13:32:55 +0000
Message-ID: <47851.c427367306@nixpkgs.nixlore.dev>
In-Reply-To: <47851@nixpkgs.nixlore.dev>
References: <47851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47851#issuecomment-427367306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47851&attempt_id=ac8836e3-1593-4eb5-a862-8272b0abcd19)

Attempted: imagemagick7

Partial log (click to expand)
```
copying path '/nix/store/w780sp89kgazklkcnyl27mkjagxpv7ks-mesa-noglu-18.2.1-drivers' from 'https://cache.nixos.org'...
100 12.2M    0 12.2M    0     0  7041k      0 --:--:--  0:00:01 --:--:-- 9113k
unpacking source archive /build/7.0.8-12.tar.gz
copying path '/nix/store/ygqzphg705x8grwaakijhi9yxkbkq81l-libXdamage-1.1.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hkqrzx815cmcbzrh0l12ir495hpiplvh-mesa-noglu-18.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w51bm5l0pmq921c4ncbzjvbd5hlpr095-libGL-1.0.0-dev' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/0igpm7yyqlf89y3bl0yvmbkfvqrxq3fmn4q1k6ivkv4pzy398cc4.nar.xz': HTTP error 503; retrying in 347 ms
error 7 while decompressing xz file
cannot build derivation '/nix/store/sxr8jd87awpxbpyjjglhx6q9ck0kg2vn-imagemagick-7.0.8-12.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sxr8jd87awpxbpyjjglhx6q9ck0kg2vn-imagemagick-7.0.8-12.drv' failed
```
