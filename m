From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3 -> 2.3.1
Date: Tue, 05 Jun 2018 23:09:11 +0000
Message-ID: <41501.c394888795@nixpkgs.nixlore.dev>
In-Reply-To: <41501@nixpkgs.nixlore.dev>
References: <41501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41501#issuecomment-394888795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41501&attempt_id=2edca2eb-7412-429f-a8cf-b6edff022ca0)

Attempted: xpra

Partial log (click to expand)
```
   char *__pyx_v_a_2d_char_ptr_array[10][20];
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
cvardef.cpp:1074:10: warning: variable ‘__pyx_v_a_2d_char_ptr_ptr_array’ set but not used [-Wunused-but-set-variable]
   char **__pyx_v_a_2d_char_ptr_ptr_array[10][20];
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
==============================
building of '/nix/store/n3pfmiijz0b0gz8kv518ns8k9hmp32j2-python2.7-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/090ad1w9x3nyr7whn78lrv187197g38z-python2.7-rencode-git20150810.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/801q6rwr011143vdp862icc8px0v4sbx-xpra-2.3.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/801q6rwr011143vdp862icc8px0v4sbx-xpra-2.3.1.drv' failed
```
