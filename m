From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 22.0.2 -> 22.0.3
Date: Wed, 03 Oct 2018 13:33:17 +0000
Message-ID: <47756.c426638787@nixpkgs.nixlore.dev>
In-Reply-To: <47756@nixpkgs.nixlore.dev>
References: <47756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47756#issuecomment-426638787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47756&attempt_id=fa24d2e7-6fb4-4328-a380-02732c3c42b6)

Attempted: obs-studio

Partial log (click to expand)
```
100   128    0   128    0     0   1684      0 --:--:-- --:--:-- --:--:--  1684
builder for '/nix/store/hvjwn3xwr1cr39fg8wbgl5i68raxki5a-live555-2018.02.28.drv' failed with exit code 2
100   129    0   129    0     0    821      0 --:--:-- --:--:-- --:--:--   821
copying path '/nix/store/q3dw4l9rq1rdw4qvzng53fl3n89wxpaf-libcaca-0.99.beta19-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kh2lv6mshdsxzz4ncmnvrldcm5j7giay-samba-4.7.9-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/2w4gv5knvpa30v69mpwx1ajv0nsy4mv1-vlc-3.0.4.drv': 1 dependencies couldn't be built
100 5874k    0 5874k    0     0  6420k      0 --:--:-- --:--:-- --:--:-- 9107k
unpacking source archive /build/22.0.3.tar.gz
cannot build derivation '/nix/store/cfgmdr82kn9rhkc24vb8dfka60k6rl2f-obs-studio-22.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cfgmdr82kn9rhkc24vb8dfka60k6rl2f-obs-studio-22.0.3.drv' failed
```
