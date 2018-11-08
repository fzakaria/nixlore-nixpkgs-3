From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.7.0 -> 8.7.1
Date: Thu, 08 Nov 2018 17:49:33 +0000
Message-ID: <49923.c437093671@nixpkgs.nixlore.dev>
In-Reply-To: <49923@nixpkgs.nixlore.dev>
References: <49923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49923#issuecomment-437093671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49923&attempt_id=8866c7dc-b90c-4c97-b8b9-bca9709f28b2)

Attempted: vips

Partial log (click to expand)
```

trying https://github.com/libvips/libvips/archive/v8.7.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   123    0   123    0     0    465      0 --:--:-- --:--:-- --:--:--   464
100 12.9M    0 12.9M    0     0  6504k      0 --:--:--  0:00:02 --:--:-- 15.1M
unpacking source archive /private/tmp/nix-build-source.drv-0/v8.7.1.tar.gz
fixed-output derivation produced path '/nix/store/nzjxwpd58gc0pja2n91jjwjaryfgs5zx-source' with sha256 hash '0y1ir6jmgngsk8xy533qa886ysrfmqppv343c5xlya5ipjkbpwqj' instead of the expected hash '1wsfa16qf4rka0sms1mn5jfcrnnqjhwqmmhkgqx8wxdd35vdbaql'
cannot build derivation '/nix/store/aj74mdambwjv0f8q8amjvyx9205j0frr-vips-8.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/aj74mdambwjv0f8q8amjvyx9205j0frr-vips-8.7.1.drv' failed
```
