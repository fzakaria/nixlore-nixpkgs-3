From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Thu, 09 Aug 2018 21:07:12 +0000
Message-ID: <44841.c411897366@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-411897366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44841&attempt_id=366dcb3b-e604-4112-a2f0-f112646c2ef4)

Attempted: nix1

The following builds were skipped because they don't evaluate on aarch64-linux: hydra

Partial log (click to expand)
```
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these paths will be fetched (0.75 MiB download, 3.18 MiB unpacked):
  /nix/store/9lvd1zk0h23vkn0bawqxz7zchkyv4338-perl-WWW-Curl-4.17
  /nix/store/fi43kyl9psyi71xrri4q4w4mykfv90kr-nix-1.11.16
copying path '/nix/store/9lvd1zk0h23vkn0bawqxz7zchkyv4338-perl-WWW-Curl-4.17' from 'https://cache.nixos.org'...
copying path '/nix/store/fi43kyl9psyi71xrri4q4w4mykfv90kr-nix-1.11.16' from 'https://cache.nixos.org'...
/nix/store/fi43kyl9psyi71xrri4q4w4mykfv90kr-nix-1.11.16
```
