From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig doesn't cross compile
Date: Mon, 19 Nov 2018 23:33:21 +0000
Message-ID: <50801.c440080989@nixpkgs.nixlore.dev>
In-Reply-To: <50801@nixpkgs.nixlore.dev>
References: <50801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50801#issuecomment-440080989
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
copying path '/nix/store/xncfspawp84pnsqvpgycjd48wshspqmn-meson-0.46.1' from 'https://cache.nixos.org'...
  copying path '/nix/store/8c812gpjnz4r2waq0daby132m6l4pglq-openexr-2.3.0' from 'https://cache.nixos.org'...
  building '/nix/store/8xzhx3fdw8b5v77fkcfpzm9mmb9g3jj8-fc-cache-armv6l-unknown-linux-gnueabihf.drv'...
  /nix/store/7gknzrjjvx5ysj7d2mhng58z5bcp48y2-stdenv-linux/setup: line 1279: fc-cache: command not found
  builder for '/nix/store/8xzhx3fdw8b5v77fkcfpzm9mmb9g3jj8-fc-cache-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 127
```

Now no matter what Im compiling, I get the above. fc-cache not found.
