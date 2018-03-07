From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Flexible target matching for darwin
Date: Wed, 07 Mar 2018 17:35:29 +0000
Message-ID: <36378.c371218631@nixpkgs.nixlore.dev>
In-Reply-To: <36378@nixpkgs.nixlore.dev>
References: <36378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36378#issuecomment-371218631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36378&attempt_id=059689ac-1d39-432a-9163-957a58518f0b)

Partial log (click to expand)
```
these paths will be fetched (8.27 MiB download, 53.84 MiB unpacked):
  /nix/store/0vj17gip63r5ix80qfjxixmjf3rpm6lh-mpfr-3.1.6
  /nix/store/36gpmflnfv3rhbvsb9qpvhpgi4956gza-hook
  /nix/store/gsli150kw9f1jpwzcal2s6md3k6k53hl-gdb-8.1
copying path '/nix/store/36gpmflnfv3rhbvsb9qpvhpgi4956gza-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/0vj17gip63r5ix80qfjxixmjf3rpm6lh-mpfr-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/gsli150kw9f1jpwzcal2s6md3k6k53hl-gdb-8.1' from 'https://cache.nixos.org'...
/nix/store/gsli150kw9f1jpwzcal2s6md3k6k53hl-gdb-8.1
```
