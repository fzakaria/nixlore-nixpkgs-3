From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: Fixes build with fribidi version 1.0
Date: Mon, 18 Jun 2018 10:02:01 +0000
Message-ID: <42130.c398004652@nixpkgs.nixlore.dev>
In-Reply-To: <42130@nixpkgs.nixlore.dev>
References: <42130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42130#issuecomment-398004652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42130&attempt_id=50ffec89-908d-49d5-b826-36ef957cb1e4)

Attempted: vlc

Partial log (click to expand)
```
make[1]: *** [Makefile:32: Media.o] Error 1
make[1]: Leaving directory '/build/live/liveMedia'
make: *** [Makefile:33: all] Error 2
100  3410    0  3410    0     0  18138      0 --:--:-- --:--:-- --:--:-- 18138
builder for '/nix/store/lmyzwzhdgryb69amh53rg2ziabwhhsds-live555-2018.02.28.drv' failed with exit code 2
copying path '/nix/store/fghbf07kxjwxn6fimb4hy6pfl9c4qkks-ffmpeg-3.4.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/slf0ir4s44hw8f42c1wd1f58hcbgkak6-ffmpeg-3.4.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6c3f8k21yz75nmfqzlg5m3nmq8qmpmy9-samba-4.7.6-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/fmi8x2fna7mlm40b2skx546l0hhjikfq-vlc-3.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fmi8x2fna7mlm40b2skx546l0hhjikfq-vlc-3.0.3.drv' failed
```
