From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: drop 5.6 and 7.0
Date: Sun, 29 Jul 2018 15:42:58 +0000
Message-ID: <44197.c408686267@nixpkgs.nixlore.dev>
In-Reply-To: <44197@nixpkgs.nixlore.dev>
References: <44197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44197#issuecomment-408686267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44197&attempt_id=feff3b8d-8c94-4aca-9faf-1ca9af959ea3)

Attempted: php

Partial log (click to expand)
```
these paths will be fetched (20.71 MiB download, 95.67 MiB unpacked):
  /nix/store/f23wxivkkcm9rxr6rik47w5mlgdac2lv-php-7.2.7
  /nix/store/gldafhy3amkqzlrjj23aqizkihkax8ai-systemd-238-lib
  /nix/store/rm0cnbmn5wg6wl7k467x6z42ddp5zpk9-libgcrypt-1.8.3
  /nix/store/v90zp63c5gv2qrxsqaq5nja51zxqsl59-postgresql-9.6.9-lib
copying path '/nix/store/v90zp63c5gv2qrxsqaq5nja51zxqsl59-postgresql-9.6.9-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/rm0cnbmn5wg6wl7k467x6z42ddp5zpk9-libgcrypt-1.8.3' from 'https://cache.nixos.org'...
copying path '/nix/store/gldafhy3amkqzlrjj23aqizkihkax8ai-systemd-238-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/f23wxivkkcm9rxr6rik47w5mlgdac2lv-php-7.2.7' from 'https://cache.nixos.org'...
/nix/store/f23wxivkkcm9rxr6rik47w5mlgdac2lv-php-7.2.7
```
