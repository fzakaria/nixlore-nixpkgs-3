From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.elementpath: 1.1.8 -> 1.2.0
Date: Tue, 20 Aug 2019 16:22:16 +0000
Message-ID: <67048.r277287761@nixpkgs.nixlore.dev>
In-Reply-To: <67048@nixpkgs.nixlore.dev>
References: <67048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67048#pullrequestreview-277287761
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is seems to break 3 packages, I would hold off

PR
```
[3 built (2 failed), 6 copied (3.8 MiB), 0.5 MiB DL]
error: build of '/nix/store/fynzim2q7igmj4lziskzyg7nks1nxzx0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67048
4 package failed to build:
python27Packages.xmlschema python37Packages.fints python37Packages.sepaxml python37Packages.xmlschema

2 package were build:
python27Packages.elementpath python37Packages.elementpath
```
master
```
[16:07:54] jon@jon-workstation ~/projects/nixpkgs (master)
$ nix build -f . python27Packages.xmlschema python37Packages.fints python37Packages.sepaxml python37Packages.xmlschema
[6 copied (5.3 MiB), 0.9 MiB DL]
```
