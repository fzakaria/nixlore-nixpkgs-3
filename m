From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq fix darwin build
Date: Mon, 30 Jul 2018 12:26:27 +0000
Message-ID: <44228.c408845921@nixpkgs.nixlore.dev>
In-Reply-To: <44228@nixpkgs.nixlore.dev>
References: <44228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44228#issuecomment-408845921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44228&attempt_id=fed196f8-9270-44f2-bb99-37131c9c8b8d)

Attempted: jq

Partial log (click to expand)
```
these paths will be fetched (0.32 MiB download, 1.24 MiB unpacked):
  /nix/store/4hsm7i5595lqll15d4bvmwap1pybngcv-jq-1.5-lib
  /nix/store/70ssqrfmc50kgh5kgww6sqyy2llny4w0-jq-1.5-bin
  /nix/store/sbzqs2kcv94ffdf14x6b7rap18yg2h6y-onig-6.8.2
copying path '/nix/store/sbzqs2kcv94ffdf14x6b7rap18yg2h6y-onig-6.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4hsm7i5595lqll15d4bvmwap1pybngcv-jq-1.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/70ssqrfmc50kgh5kgww6sqyy2llny4w0-jq-1.5-bin' from 'https://cache.nixos.org'...
/nix/store/70ssqrfmc50kgh5kgww6sqyy2llny4w0-jq-1.5-bin
```
