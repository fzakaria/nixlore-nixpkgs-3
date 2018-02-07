From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp 2.0.54 -> 2.1.28 (current stable)
Date: Wed, 07 Feb 2018 01:54:22 +0000
Message-ID: <34680.c363629391@nixpkgs.nixlore.dev>
In-Reply-To: <34680@nixpkgs.nixlore.dev>
References: <34680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34680#issuecomment-363629391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34680&attempt_id=854830c7-336f-45d6-bbf6-e4d0fea74281)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/bin  /nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/sbin
patching script interpreter paths in /nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28
/nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28...
moving /nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/sbin/* to /nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28/bin
/nix/store/9haq9ampklydx2dcigkvmlz7rh3rsabv-burp-2.1.28
```
