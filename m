From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.5 -> 1.1.6
Date: Tue, 12 Jun 2018 13:49:12 +0000
Message-ID: <41845.c396595703@nixpkgs.nixlore.dev>
In-Reply-To: <41845@nixpkgs.nixlore.dev>
References: <41845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41845#issuecomment-396595703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41845&attempt_id=5a2b7f6e-15f9-42e6-a5a5-463d19841c48)

Attempted: borgbackup

Partial log (click to expand)
```
   char __pyx_v_a_2d_char_array[10][20];
        ^~~~~~~~~~~~~~~~~~~~~~~
cvardef.cpp:1071:9: warning: variable ‘__pyx_v_a_2d_char_ptr_array’ set but not used [-Wunused-but-set-variable]
   char *__pyx_v_a_2d_char_ptr_array[10][20];
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
cvardef.cpp:1072:10: warning: variable ‘__pyx_v_a_2d_char_ptr_ptr_array’ set but not used [-Wunused-but-set-variable]
   char **__pyx_v_a_2d_char_ptr_ptr_array[10][20];
building of '/nix/store/2c3syjp4rp89qkc26xfd28j0khcgzzwk-python3.6-Cython-0.28.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zgggra6fbd6biqz9a6d3f0pp7pifpxdy-borgbackup-1.1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zgggra6fbd6biqz9a6d3f0pp7pifpxdy-borgbackup-1.1.6.drv' failed
```
