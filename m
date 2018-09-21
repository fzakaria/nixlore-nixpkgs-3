From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: add dependency on mesa_noglu.dev
Date: Fri, 21 Sep 2018 15:29:31 +0000
Message-ID: <47132.c423574166@nixpkgs.nixlore.dev>
In-Reply-To: <47132@nixpkgs.nixlore.dev>
References: <47132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47132#issuecomment-423574166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47132&attempt_id=76d80f25-7bf7-4161-b972-240addcce33a)

Attempted: enlightenment.rage

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/nar/0spn321vmh9w9pij9wd8myf4zz6jwhzy7lz3d73x57zhmwyb08w8.nar.xz': HTTP error 503; retrying in 5439 ms
warning: unable to download 'https://cache.nixos.org/nar/0jr9i63j3blv3d7k0cb1gllph1dqplbxbn10mrjznwykhfjf9473.nar.xz': HTTP error 503; retrying in 4908 ms
warning: unable to download 'https://cache.nixos.org/nar/0jr9i63j3blv3d7k0cb1gllph1dqplbxbn10mrjznwykhfjf9473.nar.xz': HTTP error 503; retrying in 9207 ms
warning: unable to download 'https://cache.nixos.org/nar/0spn321vmh9w9pij9wd8myf4zz6jwhzy7lz3d73x57zhmwyb08w8.nar.xz': HTTP error 503; retrying in 8602 ms
warning: unable to download 'https://cache.nixos.org/nar/0spn321vmh9w9pij9wd8myf4zz6jwhzy7lz3d73x57zhmwyb08w8.nar.xz': HTTP error 503; retrying in 21372 ms
warning: unable to download 'https://cache.nixos.org/nar/0jr9i63j3blv3d7k0cb1gllph1dqplbxbn10mrjznwykhfjf9473.nar.xz': HTTP error 503; retrying in 20135 ms
unable to download 'https://cache.nixos.org/nar/0jr9i63j3blv3d7k0cb1gllph1dqplbxbn10mrjznwykhfjf9473.nar.xz': HTTP error 503
unable to download 'https://cache.nixos.org/nar/0spn321vmh9w9pij9wd8myf4zz6jwhzy7lz3d73x57zhmwyb08w8.nar.xz': HTTP error 503
cannot build derivation '/nix/store/warfmy19f4a0nc72c9j8siladra2ynr0-rage-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/warfmy19f4a0nc72c9j8siladra2ynr0-rage-0.3.0.drv' failed
```
