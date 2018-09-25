From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Tue, 25 Sep 2018 03:35:23 +0000
Message-ID: <47222.c424196773@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-424196773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=4ae634d4-bff1-466e-9708-fc9d80294c53)

Attempted: autoPatchelfHook

The following builds were skipped because they don't evaluate on aarch64-linux: elasticsearch

Partial log (click to expand)
```
copying path '/nix/store/5mkmmv570vcd316zyrl2gjx9fx7diamx-paxctl-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/l23i4s7n3vk2va4l366ik1a78lxhkkdf-xz-5.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/l93zy028a4b7d7md143nsccx7p7micsi-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/01yaafshnlclr1i1mdc6l0pk30z3zady-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/7rwg9nnr957pr9p715yfan908m4f8zbh-xz-5.2.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/102z71i6ps917xm39il291dc2dqbj52g-diffutils-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nghz9s7syj5hjflq9fk0r6480sh18h04-findutils-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vhyv19xv3lzs9sdd8ss81fx05bq96zv0-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/lm4lv4sba3q6ig58f1mmywwwnacg4l7i-auto-patchelf-hook.drv'...
/nix/store/sz89qqp9djg1axnasbi3l050qrin5v1v-auto-patchelf-hook
```
