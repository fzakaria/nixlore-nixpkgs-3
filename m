From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix breakage on aarch64, where "isArm" is false
Date: Wed, 28 Feb 2018 15:44:54 +0000
Message-ID: <36129.c369280977@nixpkgs.nixlore.dev>
In-Reply-To: <36129@nixpkgs.nixlore.dev>
References: <36129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36129#issuecomment-369280977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36129&attempt_id=f42a7987-7c23-4aad-b9bd-50bc4a731be6)

Partial log (click to expand)
```
these paths will be fetched (37.20 MiB download, 155.10 MiB unpacked):
  /nix/store/5yrxhk1wiwvgyz4hvj3nvlwmajw433rk-gcc-7.3.0-lib
  /nix/store/k4h6nvmbij9ikv30r6bdh10hqngc9hj1-gcc-7.3.0
  /nix/store/m81z2skf0g9pg8xv2lykq9l5sdxyi646-gcc-wrapper-7.3.0
copying path '/nix/store/5yrxhk1wiwvgyz4hvj3nvlwmajw433rk-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/k4h6nvmbij9ikv30r6bdh10hqngc9hj1-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m81z2skf0g9pg8xv2lykq9l5sdxyi646-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/53h1zds6q5k4ab4l7430fbddn0l0iq1c-clang-wrapper-5.0.1
/nix/store/m81z2skf0g9pg8xv2lykq9l5sdxyi646-gcc-wrapper-7.3.0
```
