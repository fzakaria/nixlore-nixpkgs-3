From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 3.13 -> 3.14
Date: Thu, 30 Aug 2018 08:31:31 +0000
Message-ID: <45753.c417236010@nixpkgs.nixlore.dev>
In-Reply-To: <45753@nixpkgs.nixlore.dev>
References: <45753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45753#issuecomment-417236010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45753&attempt_id=e2d2dfe5-8698-4dd2-a11d-f71e905d5377)

Attempted: wineUnstable, wineStaging

Partial log (click to expand)
```
copying path '/nix/store/jx05xvfdzd0mkrc6lvwbc0qbxpmhgyma-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5bd9r11dj22g75ajn4dqaz0sfb7k19g6-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/m4w591cxljd4w2hybjhrppg5r7qyrxcv-mesa-noglu-18.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xghvfnvycywisdplc8khr0v1108q9pxa-mesa-noglu-18.1.5-osmesa' from 'https://cache.nixos.org'...
copying path '/nix/store/9nb22yw6g9ij0y4nf51mm7hysz9imqnf-libGL-1.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pxksvp6a71k3xjsv6wkc20qjcz80c7iq-cairo-1.15.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qdhfgfjfqn0x0hhdf42hl7n952i2b2n5-glu-9.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s6lvbpc2icpbzzwnsxgjgxyd5qyvhlkl-libGLU-combined' from 'https://cache.nixos.org'...
copying path '/nix/store/lykqf91xgad0slvqgp89hz3h3hd5j85w-pango-1.42.1-dev' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/wba1zb762qsa0vsd1yr8l66qar4v313b-wine-3.14.drv', but I am a 'aarch64-linux'
```
