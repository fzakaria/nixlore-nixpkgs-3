From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: added simple set/get test
Date: Sat, 09 Jun 2018 00:10:11 +0000
Message-ID: <41731.c395923192@nixpkgs.nixlore.dev>
In-Reply-To: <41731@nixpkgs.nixlore.dev>
References: <41731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41731#issuecomment-395923192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41731&attempt_id=3d4fef30-8fdb-40b1-80fc-b8106da56e06)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.memcached

Partial log (click to expand)
```
Cannot nix-instantiate `tests.memcached' because:
error: undefined variable 'callTests' at /var/lib/gc-of-borg/nix-test-rs-20/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-20/nixos/release.nix:337:21

```
