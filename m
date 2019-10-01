From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.cornice: 3.5.1 -> 3.6.0
Date: Tue, 01 Oct 2019 00:25:32 +0000
Message-ID: <69755.r295317278@nixpkgs.nixlore.dev>
In-Reply-To: <69755@nixpkgs.nixlore.dev>
References: <69755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69755#pullrequestreview-295317278
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in the python27Packages.WSME package (builds on master)

```
[4 built (1 failed), 33 copied (34.1 MiB), 5.0 MiB DL]
error: build of '/nix/store/jv0v2q776gi21jj8vv6fzbx5l69d8bdk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69755
1 package are marked as broken and were skipped:
python27Packages.serversyncstorage

1 package failed to build:
python27Packages.WSME

3 package were build:
python27Packages.cornice python27Packages.tokenserver python37Packages.cornice
```
