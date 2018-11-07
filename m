From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 18.09: backport nix 2.1.1 -> 2.1.2 -> 2.1.3
Date: Wed, 07 Nov 2018 08:03:40 +0000
Message-ID: <49820.c436537485@nixpkgs.nixlore.dev>
In-Reply-To: <49820@nixpkgs.nixlore.dev>
References: <49820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49820#issuecomment-436537485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49820&attempt_id=de254f84-b285-407e-99bb-b5aa0942985e)

Attempted: nix

Partial log (click to expand)
```
these paths will be fetched (1.64 MiB download, 8.41 MiB unpacked):
  /nix/store/3779bjkb6jl54gq8cilp4i3k9xj896jj-nix-2.1.3-man
  /nix/store/jcn4livg4hf39jmz6pb032m8b85k9k7m-nix-2.1.3
copying path '/nix/store/3779bjkb6jl54gq8cilp4i3k9xj896jj-nix-2.1.3-man' from 'https://cache.nixos.org'...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
copying path '/nix/store/jcn4livg4hf39jmz6pb032m8b85k9k7m-nix-2.1.3' from 'https://cache.nixos.org'...
/nix/store/jcn4livg4hf39jmz6pb032m8b85k9k7m-nix-2.1.3
```
