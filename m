From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 14:28:07 +0000
Message-ID: <47222.c423820565@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423820565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=fa7a5c2d-260d-4016-8d69-851bd6eee2d6)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
  /nix/store/j6migyd1qv56z6mspvbskwjx96yaqfa6-coreutils-8.29
  /nix/store/nghz9s7syj5hjflq9fk0r6480sh18h04-findutils-4.6.0
  /nix/store/vhyv19xv3lzs9sdd8ss81fx05bq96zv0-stdenv-linux
copying path '/nix/store/bkzcra2m4fn9y0jjhlzb2s66b97rjf32-file-5.34' from 'https://cache.nixos.org'...
copying path '/nix/store/j6migyd1qv56z6mspvbskwjx96yaqfa6-coreutils-8.29' from 'https://cache.nixos.org'...
copying path '/nix/store/102z71i6ps917xm39il291dc2dqbj52g-diffutils-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nghz9s7syj5hjflq9fk0r6480sh18h04-findutils-4.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vhyv19xv3lzs9sdd8ss81fx05bq96zv0-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/sd8kxd0ndkl7cls9cydvgpdgnzvm9b89-auto-patchelf-hook.drv'...
/nix/store/g8gx227yax0zvz3qb79mqvqfqyf9b6lz-auto-patchelf-hook
```
