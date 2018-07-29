From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Add config flag for tidy
Date: Sun, 29 Jul 2018 15:16:52 +0000
Message-ID: <44194.c408684611@nixpkgs.nixlore.dev>
In-Reply-To: <44194@nixpkgs.nixlore.dev>
References: <44194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44194#issuecomment-408684611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44194&attempt_id=595c92f4-164b-4c9c-bb36-3ffce0e3ca5e)

Attempted: php

Partial log (click to expand)
```
these paths will be fetched (18.15 MiB download, 89.35 MiB unpacked):
  /nix/store/3j7cdkznyf3rykb16pfm7i0ncaklqy46-php-7.2.7
  /nix/store/l500578wpfcka1vsaqd18rv5gwmlscp8-postgresql-9.6.9-lib
  /nix/store/ljs86xdssnqnqvpa6xnyhvkzfv6w4prg-libsodium-1.0.16
  /nix/store/x2xgzcz9jmiv102zj847xshqzxcly1qh-libossp-uuid-1.6.2
copying path '/nix/store/ljs86xdssnqnqvpa6xnyhvkzfv6w4prg-libsodium-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/x2xgzcz9jmiv102zj847xshqzxcly1qh-libossp-uuid-1.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l500578wpfcka1vsaqd18rv5gwmlscp8-postgresql-9.6.9-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/3j7cdkznyf3rykb16pfm7i0ncaklqy46-php-7.2.7' from 'https://cache.nixos.org'...
/nix/store/3j7cdkznyf3rykb16pfm7i0ncaklqy46-php-7.2.7
```
