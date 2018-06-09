From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: added simple set/get test
Date: Sat, 09 Jun 2018 00:10:25 +0000
Message-ID: <41731.c395923216@nixpkgs.nixlore.dev>
In-Reply-To: <41731@nixpkgs.nixlore.dev>
References: <41731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41731#issuecomment-395923216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41731&attempt_id=f83c5f47-1dd5-4efd-bc64-3e277af6db49)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.memcached

Partial log (click to expand)
```
Cannot nix-instantiate `tests.memcached' because:
error: undefined variable 'callTests' at /var/lib/gc-of-borg/nix-root/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/gleber-bastion/nixos/release.nix:337:21

```
