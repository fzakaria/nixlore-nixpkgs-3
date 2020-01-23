From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.mail-parser: 3.9.3 -> 3.11.0
Date: Thu, 23 Jan 2020 00:56:42 +0000
Message-ID: <78280.r347004283@nixpkgs.nixlore.dev>
In-Reply-To: <78280@nixpkgs.nixlore.dev>
References: <78280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78280#pullrequestreview-347004283
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

python3 needs love
```
  error in mail-parser setup command: 'install_requires' must be a string or list of strings containing valid project/version requirement specifiers; Invalid requirement, parse error at "'==1.0.23'"
cannot build derivation '/nix/store/afrdgx3bg7r6nizxghh3vpyjnsq889r0-env.drv': 2 dependencies couldn't be built
[2 built (2 failed), 1 copied (0.4 MiB), 0.1 MiB DL]
error: build of '/nix/store/afrdgx3bg7r6nizxghh3vpyjnsq889r0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78280
2 package failed to build:
python37Packages.mail-parser python38Packages.mail-parser

1 package built:
python27Packages.mail-parser
```
