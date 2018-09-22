From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 18:11:05 +0000
Message-ID: <47162.c423762830@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423762830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47162&attempt_id=3e3d1efb-0890-41e3-8e7f-82dd75465739)

Attempted: php71, php72

Partial log (click to expand)
```
  /nix/store/0ch1rvqbarp29rrw6vx5f81dn9vc1pgy-libmcrypt-2.5.8
  /nix/store/0ym4zzr74b3pygkkyvpd3yzm089kzvz0-php-7.2.10
  /nix/store/bk6j93w39q2kn9zvzw98qc4wnn3zvqq0-php-7.1.22
  /nix/store/ws84zc1i9qi3v9dmi596pjiss63a7fcj-libargon2-20171227
copying path '/nix/store/ws84zc1i9qi3v9dmi596pjiss63a7fcj-libargon2-20171227' from 'https://cache.nixos.org'...
copying path '/nix/store/0ch1rvqbarp29rrw6vx5f81dn9vc1pgy-libmcrypt-2.5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/bk6j93w39q2kn9zvzw98qc4wnn3zvqq0-php-7.1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/0ym4zzr74b3pygkkyvpd3yzm089kzvz0-php-7.2.10' from 'https://cache.nixos.org'...
/nix/store/bk6j93w39q2kn9zvzw98qc4wnn3zvqq0-php-7.1.22
/nix/store/0ym4zzr74b3pygkkyvpd3yzm089kzvz0-php-7.2.10
```
