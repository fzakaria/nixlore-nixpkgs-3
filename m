From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix stdenv.system check -- should be hostPlatform
Date: Sun, 29 Apr 2018 04:08:25 +0000
Message-ID: <39666.c385224165@nixpkgs.nixlore.dev>
In-Reply-To: <39666@nixpkgs.nixlore.dev>
References: <39666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39666#issuecomment-385224165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39666&attempt_id=4f545ace-ad52-4946-813f-ad29e56360f9)

Attempted: nix

Partial log (click to expand)
```
  /nix/store/zjgm3wna02y1rmsmnyqn923kdwlyk7jj-libatomic_ops-7.6.4
copying path '/nix/store/nh08vz3fw5j5g3xhhzsl5hxy14f6ygvd-busybox-1.28.3' from 'https://cache.nixos.org'...
copying path '/nix/store/qbggnz69ddby4azz24n4scfr3d4g5p0s-nix-2.0.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/y6dkzf0099c14fx424pz342q2c0r7vkr-brotli-1.0.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/zjgm3wna02y1rmsmnyqn923kdwlyk7jj-libatomic_ops-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/asi9sck26ycrqjsc8xp5fq65sk7d437r-aws-sdk-cpp-1.4.33' from 'https://cache.nixos.org'...
copying path '/nix/store/bfh5siq8xm6nxr5dcgvcnds0z79h4xsk-boehm-gc-7.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fsvixkxm9vxq28xm6csqyrq93dx9a8va-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/vs0xgljqgak368jrylalsl4b73p74ajx-nix-2.0.1' from 'https://cache.nixos.org'...
/nix/store/vs0xgljqgak368jrylalsl4b73p74ajx-nix-2.0.1
```
