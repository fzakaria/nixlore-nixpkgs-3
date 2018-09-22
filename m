From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 15:52:21 +0000
Message-ID: <47162.c423753417@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423753417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47162&attempt_id=be598f18-4847-4c3d-83d0-96a21d687d8e)

Attempted: php71, php72

Partial log (click to expand)
```
these paths will be fetched (18.20 MiB download, 75.91 MiB unpacked):
  /nix/store/bk6j93w39q2kn9zvzw98qc4wnn3zvqq0-php-7.1.22
copying path '/nix/store/bk6j93w39q2kn9zvzw98qc4wnn3zvqq0-php-7.1.22' from 'https://cache.nixos.org'...
/nix/store/bk6j93w39q2kn9zvzw98qc4wnn3zvqq0-php-7.1.22
/nix/store/0ym4zzr74b3pygkkyvpd3yzm089kzvz0-php-7.2.10
```
