From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 21:00:58 +0000
Message-ID: <47222.c423847569@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423847569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=d66e3e43-c5d6-4ed8-91a0-249c3d369a86)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
copying path '/nix/store/7rwg9nnr957pr9p715yfan908m4f8zbh-xz-5.2.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5mc7czqfrp32mb35rjmij6545vanx435-acl-2.2.52' from 'https://cache.nixos.org'...
copying path '/nix/store/591702m05jkg4b0qigqbx8rnxfzzsvbf-gnugrep-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j6migyd1qv56z6mspvbskwjx96yaqfa6-coreutils-8.29' from 'https://cache.nixos.org'...
copying path '/nix/store/6bjfc900zpkn6mxxhbh7y4dcnrnnfdk2-gnutar-1.30' from 'https://cache.nixos.org'...
copying path '/nix/store/102z71i6ps917xm39il291dc2dqbj52g-diffutils-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nghz9s7syj5hjflq9fk0r6480sh18h04-findutils-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vhyv19xv3lzs9sdd8ss81fx05bq96zv0-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/2s6fj1pc4aakbv199hhjhspq4z5j5rzl-auto-patchelf-hook.drv'...
/nix/store/9i0x4xwjh19as5msf7zrwarcasbwr632-auto-patchelf-hook
```
