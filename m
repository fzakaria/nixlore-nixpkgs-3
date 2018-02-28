From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix breakage on aarch64, where "isArm" is false
Date: Wed, 28 Feb 2018 18:36:05 +0000
Message-ID: <36129.c369337899@nixpkgs.nixlore.dev>
In-Reply-To: <36129@nixpkgs.nixlore.dev>
References: <36129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36129#issuecomment-369337899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36129&attempt_id=5daa2e7b-4eb9-4f59-9ab9-61bf6ca129df)

Partial log (click to expand)
```
these paths will be fetched (20.36 MiB download, 96.97 MiB unpacked):
  /nix/store/02wdcrzydpjdgygrifgkkxi5qsl5866w-gcc-7.3.0-lib
  /nix/store/2amadx7k6dklsmjmp6bp4cby8jrg73ay-gcc-wrapper-7.3.0
  /nix/store/mqv160qjigci73nwyfa9pk1a4aphlqnw-gcc-7.3.0
copying path '/nix/store/02wdcrzydpjdgygrifgkkxi5qsl5866w-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mqv160qjigci73nwyfa9pk1a4aphlqnw-gcc-7.3.0' from 'https://cache.nixos.org'...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
copying path '/nix/store/2amadx7k6dklsmjmp6bp4cby8jrg73ay-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/sw52c97xmgshcjaapn5wb1qwb2zgdszg-gcc-wrapper-7.3.0
/nix/store/2amadx7k6dklsmjmp6bp4cby8jrg73ay-gcc-wrapper-7.3.0
```
