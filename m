From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8 -> 0.19.8.1
Date: Thu, 08 Mar 2018 16:22:59 +0000
Message-ID: <36530.c371539057@nixpkgs.nixlore.dev>
In-Reply-To: <36530@nixpkgs.nixlore.dev>
References: <36530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36530#issuecomment-371539057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36530&attempt_id=27bbf206-b4d3-4bae-b57f-a02234439e7d)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/9df9gyjy5qd05zqsd4giixsk5fk53bqc-perl-5.24.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/wnzjw6wna0mwiifxkmj1gzm92hxwlax7-pkg-config-0.29.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/bya6576zadyxcldhsjgqpp2wz8f2i54y-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/w91hs14c73xgaff726z9dqr7gjdxbnlb-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fxl05kmv3gz4xqw3fyjyjykn64c2kn7b-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/28m7j548wa1xd96v3p64gfl6i89jc6dv-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/4m8658f857b6l0n4xv9v1ab0mz001iij-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/38kkfaavldl7gzrx99583h5afpk5rcm1-gettext-0.19.8.1.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/60b91f5329lw87njdwl8g2l7w2qmx8i1-gettext-0.19.8.1.drv’: 4 dependencies couldn't be built
error: build of ‘/nix/store/60b91f5329lw87njdwl8g2l7w2qmx8i1-gettext-0.19.8.1.drv’ failed
```
