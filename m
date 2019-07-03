From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cleo: 0.7.4 -> 0.7.5
Date: Wed, 03 Jul 2019 02:50:04 +0000
Message-ID: <64222.r257237601@nixpkgs.nixlore.dev>
In-Reply-To: <64222@nixpkgs.nixlore.dev>
References: <64222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64222#pullrequestreview-257237601
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this build for you on Mac? Because i get:
```
  ERROR: No matching distribution found for glob2<0.7,>=0.6; python_version >= "2.7" and python_version < "2.8" or python_version >= "3.4" and python_version < "3.5" (from poetry==0.12.16)
cannot build derivation '/nix/store/q4jb91ksf3f2g95jv5cc0cf29yvbd92a-env.drv': 3 dependencies couldn't be built
[4 built (3 failed), 0.0 MiB DL]
error: build of '/nix/store/q4jb91ksf3f2g95jv5cc0cf29yvbd92a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64222
3 package failed to build:
python27Packages.cleo python27Packages.poetry python37Packages.cleo
```
