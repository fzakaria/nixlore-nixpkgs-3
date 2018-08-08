From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tengine: init init at v2.2.2
Date: Wed, 08 Aug 2018 08:45:49 +0000
Message-ID: <44146.c411333537@nixpkgs.nixlore.dev>
In-Reply-To: <44146@nixpkgs.nixlore.dev>
References: <44146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44146#issuecomment-411333537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44146&attempt_id=09d8c21f-6feb-4e70-959d-fb51fb2e4db8)

Attempted: tengine

Partial log (click to expand)
```
checking for TCP_INFO ... found
checking for accept4() ... found
checking for kqueue AIO support ... not found
checking for Linux AIO support ... not found

./configure: no supported file AIO was found
Currently file AIO is supported on FreeBSD 4.3+ and Linux 2.6.22+ only

builder for '/nix/store/5mv5k0hk08ppiz2izhci05yz8iz42f41-tengine-2.2.2.drv' failed with exit code 1
error: build of '/nix/store/5mv5k0hk08ppiz2izhci05yz8iz42f41-tengine-2.2.2.drv' failed
```
