From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-ftpd: 1.0.46 -> 1.0.47
Date: Wed, 28 Feb 2018 03:24:19 +0000
Message-ID: <35979.c369108941@nixpkgs.nixlore.dev>
In-Reply-To: <35979@nixpkgs.nixlore.dev>
References: <35979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35979#issuecomment-369108941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35979&attempt_id=68db349e-6492-4437-bd1b-20e9167e6d77)

Partial log (click to expand)
```
checking for in_port_t... yes
checking for sig_atomic_t... yes
checking whether clang needs -traditional... no
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking if malloc debugging is wanted... no
checking for cap_init in -lcap... no
configure: error: PAM headers not found.
builder for '/nix/store/plqmq0x7r82an66jxa8hiqsc9dmghfxc-pure-ftpd-1.0.47.drv' failed with exit code 1
error: build of '/nix/store/plqmq0x7r82an66jxa8hiqsc9dmghfxc-pure-ftpd-1.0.47.drv' failed
```
