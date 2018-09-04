From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Tue, 04 Sep 2018 03:45:03 +0000
Message-ID: <45727.c418232742@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-418232742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45727&attempt_id=697f5744-390b-4668-8a7a-ff2c222742f2)

Attempted: ghc, nix

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd

Partial log (click to expand)
```
copying path '/nix/store/936fwryxrkhdhjq1ic2h95vx24yc8gls-curl-7.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7ap80dcgzw4d4wvcrh5is54y0b2fsq93-ghc-8.4.3-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/phlh1mayxzra4jvhx833myyvjbdyyvhw-gmp-6.1.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x4pfd1vp87ykgxxqrcn028hzfp70jkjj-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/rw2008dcqvw7pwpv93ia822vj8h6av0k-ghc-8.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9k1x12sm6rd2bnhg5d6b9x8rkw58m3g1-boehm-gc-7.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/kxyg6rxh3w2gk27xmnwii5xgjcahkjjw-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/cw6g6ia7q6v5rcih81zfdcjyjbqibisy-nix-2.1' from 'https://cache.nixos.org'...
/nix/store/rw2008dcqvw7pwpv93ia822vj8h6av0k-ghc-8.4.3
/nix/store/cw6g6ia7q6v5rcih81zfdcjyjbqibisy-nix-2.1
```
