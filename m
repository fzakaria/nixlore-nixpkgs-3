From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 27 Sep 2018 14:59:43 +0000
Message-ID: <45727.c425125870@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-425125870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45727&attempt_id=bfff9198-4542-4bc2-8fd8-025d1650c713)

Attempted: nix, systemd

The following builds were skipped because they don't evaluate on aarch64-linux: ghc

Partial log (click to expand)
```
copying path '/nix/store/0i80air3rcm5b1964wr5ymcnd8cbqk60-busybox-1.29.3' from 'https://cache.nixos.org'...
copying path '/nix/store/1zymllml853wicjnhrj642x36c26ahxh-nix-2.1.2-man' from 'https://cache.nixos.org'...
copying path '/nix/store/xyxz2yfvwn7niv9crpch1zmcrqqmympk-brotli-1.0.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mzrzm5ddaz8bfrq2i6dcy6z2dqpjcagp-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nxxlrwqgjf9qlw50q0sy2j56nvjrzzsj-aws-sdk-cpp-1.5.17' from 'https://cache.nixos.org'...
copying path '/nix/store/f3s7vls5bw7h2h0bkby4bgkakzxaqbfv-curl-7.59.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d9qd0i32s39mz1ax2nwayr7y8pmc526x-boehm-gc-7.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/3vp7cpjpq49jc1g1663gsgd1nfp44v18-nix-2.1.2' from 'https://cache.nixos.org'...
/nix/store/3vp7cpjpq49jc1g1663gsgd1nfp44v18-nix-2.1.2
/nix/store/kcdgk5ww9h7amv7vk4bmsl2qlhv33z2r-systemd-239
```
