From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Mon, 26 Nov 2018 00:51:39 +0000
Message-ID: <50802.c441489813@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-441489813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50802&attempt_id=960d33c5-addd-41f8-811b-25c9ccab9c0a)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/dwz8z4clzb5f37arljbhd34ifmn9010z-clang-5.0.2.drv
  /nix/store/q6iw6cww7baxq43zmwkxj491k8a07s3l-stdenv-darwin.drv
  /nix/store/m04xsjnajcngzy93svpnkvqqxp2qnkyl-auto-patchelf-hook.drv
waiting for locks or build slots...
building '/nix/store/q6iw6cww7baxq43zmwkxj491k8a07s3l-stdenv-darwin.drv'...
building '/nix/store/m04xsjnajcngzy93svpnkvqqxp2qnkyl-auto-patchelf-hook.drv'...
/nix/store/larwcz9jdjriaj9q3drwc5q0k1fb5sii-auto-patchelf-hook
```
