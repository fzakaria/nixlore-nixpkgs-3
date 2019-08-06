From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.qtawesome: 0.5.7 -> 0.6.0
Date: Tue, 06 Aug 2019 00:39:39 +0000
Message-ID: <66141.r271067314@nixpkgs.nixlore.dev>
In-Reply-To: <66141@nixpkgs.nixlore.dev>
References: <66141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66141#pullrequestreview-271067314
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binaries seem to work

```
 ./results/spyder/bin/spyder3 --help
Usage: spyder [options] files

Options:
  -h, --help            show this help message and exit
...
```
```
[6 built, 4 copied (0.5 MiB), 0.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66141
4 package were build:
python27Packages.qtawesome python27Packages.spyder python37Packages.qtawesome spyder
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
