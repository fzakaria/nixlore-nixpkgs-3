From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: disable parallel building on Darwin
Date: Wed, 28 Nov 2018 00:38:26 +0000
Message-ID: <51142.c442273678@nixpkgs.nixlore.dev>
In-Reply-To: <51142@nixpkgs.nixlore.dev>
References: <51142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51142#issuecomment-442273678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51142&attempt_id=7c353fde-a470-4904-bcd5-9a8bcf65a4ed)

Attempted: postgresql

Partial log (click to expand)
```
these paths will be fetched (4.79 MiB download, 22.07 MiB unpacked):
  /nix/store/i6q4z7hsn6gvr8igqcyjdc3yibk1pif2-postgresql-9.6.10
  /nix/store/ns72q9ms8xl5ziqn26v3yafv9y7pyv0l-postgresql-9.6.10-lib
copying path '/nix/store/ns72q9ms8xl5ziqn26v3yafv9y7pyv0l-postgresql-9.6.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/i6q4z7hsn6gvr8igqcyjdc3yibk1pif2-postgresql-9.6.10' from 'https://cache.nixos.org'...
/nix/store/i6q4z7hsn6gvr8igqcyjdc3yibk1pif2-postgresql-9.6.10
```
