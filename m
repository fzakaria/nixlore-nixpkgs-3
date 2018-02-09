From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcunit: 3.0 -> 3.0.2
Date: Fri, 09 Feb 2018 18:39:24 +0000
Message-ID: <34669.c364520353@nixpkgs.nixlore.dev>
In-Reply-To: <34669@nixpkgs.nixlore.dev>
References: <34669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34669#issuecomment-364520353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34669&attempt_id=735a9f4a-517d-47c9-8d0c-529ae5c5368e)

Partial log (click to expand)
```
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-bctoolbox-0.2.0.drv-0/source/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-bctoolbox-0.2.0.drv-0/source/build/CMakeFiles/CMakeError.log".
builder for ‘/nix/store/bhjhg90pspmkj659p956p6fadl7f08kw-bctoolbox-0.2.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/v6kxq20yc4b7nchr99kjirn4kr52bism-belle-sip-1.5.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7z9nfn003m8h2d7hx0mn6axpg82ffn31-ortp-0.27.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r4a5bbwqkfii320bd174fyrpd1a454rc-mediastreamer2-2.14.0.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/bb5g2vcsv5jza85y7230c4m644zwimy2-mediastreamer-openh264-0.0pre20160801.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/brw4w5b9z6s00gd9y27f7s0ccja1n6kv-linphone-3.10.2.drv’: 5 dependencies couldn't be built
error: build of ‘/nix/store/brw4w5b9z6s00gd9y27f7s0ccja1n6kv-linphone-3.10.2.drv’ failed
```
