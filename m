From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.clikit: 0.2.4 -> 0.3.1
Date: Wed, 03 Jul 2019 00:02:08 +0000
Message-ID: <64127.r257205315@nixpkgs.nixlore.dev>
In-Reply-To: <64127@nixpkgs.nixlore.dev>
References: <64127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64127#pullrequestreview-257205315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review pr 64127` fails
breaks the python{,3}Packages.cleo packages
python2Packages.poetry is broken for other issues

```
[6 built (3 failed), 4 copied (0.5 MiB), 0.2 MiB DL]
error: build of '/nix/store/qagxfv1amlpr6vfw3q17xyg3cdd1pgfs-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64127
3 package failed to build:
python27Packages.cleo python27Packages.poetry python37Packages.cleo
```
