From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: init at 2.8.1
Date: Sun, 12 Aug 2018 19:25:07 +0000
Message-ID: <44943.c412365850@nixpkgs.nixlore.dev>
In-Reply-To: <44943@nixpkgs.nixlore.dev>
References: <44943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44943#issuecomment-412365850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44943&attempt_id=f6adc662-ef5e-4b10-af3e-5691e57489b3)

Attempted: jameica

Partial log (click to expand)
```
100   134    0   134    0     0   1367      0 --:--:-- --:--:-- --:--:--  1367
copying path '/nix/store/2mjsfm0c4hkxamsn7rr6x2iabj95dak1-gconf-3.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5mp5vwnjrry5v28l8x406ymkmh98n0fc-gnome-vfs-2.24.4' from 'https://cache.nixos.org'...
copying path '/nix/store/122cs0dqcacf19wg19r96hzwiif3hq5v-openjdk-8u181b13-jre' from 'https://cache.nixos.org'...
100 43.4M    0 43.4M    0     0  17.7M      0 --:--:--  0:00:02 --:--:-- 19.5M
unpacking source archive /build/V_2_8_1_BUILD_449.tar.gz
output path '/nix/store/00myi168clnslz2mhnkxl3d54q4wx3ss-source' has r:sha256 hash '1w25lxjskn1yxllbv0vgvcc9f9xvgv9430dm4b59ia9baf98syd2' when '0s6fcnib2s254wb1xd11ihp2v5hm7zd19yrpa0x4jxdkaggcvdic' was expected
copying path '/nix/store/2gyhpkx2h7qgr2pxg09jigs7wvdayj70-openjdk-8u181b13' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/4wdv0qdckvvk7mrrjd96lgpaxr5iv2zq-jameica-2.8.1-449.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4wdv0qdckvvk7mrrjd96lgpaxr5iv2zq-jameica-2.8.1-449.drv' failed
```
