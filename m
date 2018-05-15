From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multibootusb: init at 9.2.0
Date: Tue, 15 May 2018 15:57:03 +0000
Message-ID: <40184.c389219556@nixpkgs.nixlore.dev>
In-Reply-To: <40184@nixpkgs.nixlore.dev>
References: <40184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40184#issuecomment-389219556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40184&attempt_id=717ce896-951a-4a94-8793-c5b16d81336f)

Attempted: multibootusb

Partial log (click to expand)
```
100   126    0   126    0     0    160      0 --:--:-- --:--:-- --:--:--   160
100 14.2M  100 14.2M    0     0  3404k      0  0:00:04  0:00:04 --:--:-- 4939k
unpacking source archive /build/v9.2.0.tar.gz
building '/nix/store/r2xzipw1a1s4gsbcm69pg8lqqz69lbpw-multibootusb-9.2.0.drv'...
unpacking sources
unpacking source archive /nix/store/qy26f733d5mixhxnaii98zpy3hn9hj20-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/uninstall.py
installing
/nix/store/4jb9qfrmpbssz56p00rcf66xf2cvljik-multibootusb-9.2.0
```
