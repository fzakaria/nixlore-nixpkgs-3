From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpoison: init at 0.7
Date: Fri, 23 Feb 2018 04:51:39 +0000
Message-ID: <35109.c367909197@nixpkgs.nixlore.dev>
In-Reply-To: <35109@nixpkgs.nixlore.dev>
References: <35109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35109#issuecomment-367909197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35109&attempt_id=98f47c88-e94a-45bf-b856-46d2202f290a)

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash CC=cc
gcc -lnet -o arpoison `libnet-config --defines` -I/opt/local/include -L/opt/local/lib arpoison.c
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:5: arpoison] Error 127
builder for '/nix/store/xfgdcb6q9ipspxhjalb6vqsk5d6sm5zw-arpoison-0.7.drv' failed with exit code 2
error: build of '/nix/store/xfgdcb6q9ipspxhjalb6vqsk5d6sm5zw-arpoison-0.7.drv' failed
```
