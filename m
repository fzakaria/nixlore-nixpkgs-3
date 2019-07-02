From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.tomlkit: 0.5.3 -> 0.5.4
Date: Tue, 02 Jul 2019 23:36:15 +0000
Message-ID: <64161.r257199183@nixpkgs.nixlore.dev>
In-Reply-To: <64161@nixpkgs.nixlore.dev>
References: <64161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64161#pullrequestreview-257199183
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64161` fails, kinda
The two packages it fails to build are already broken on master. I don't think this PR is a regression, just some packages need to be fixed.

```
[4 built (1 failed), 37 copied (10.0 MiB), 3.5 MiB DL]
error: build of '/nix/store/78py6ilxmyl5s9hmylc6vgzaa4lw3g6n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64161
1 package are marked as broken and were skipped:
google-music-scripts

1 package failed to build:
python27Packages.poetry

3 package were build:
poetry python27Packages.tomlkit python37Packages.tomlkit
```
