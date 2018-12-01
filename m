From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Sat, 01 Dec 2018 02:27:39 +0000
Message-ID: <51229.c443391985@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#issuecomment-443391985
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the patch
```
$ exa -T result/
result
├── bin
│  ├── fedpkg
│  └── fedpkg-stage
├── etc
│  └── rpkg
│     ├── fedpkg-stage.conf
│     └── fedpkg.conf
├── lib
│  └── python2.7
│     └── site-packages
│        ├── fedpkg
│        │  ├── __init__.py
│        │  ├── __init__.pyc
│        │  ├── __main__.py
│        │  ├── __main__.pyc
│        │  ├── cli.py
│        │  ├── cli.pyc
│        │  ├── lookaside.py
│        │  └── lookaside.pyc
│        └── fedpkg-1.29.dist-info
│           ├── COPYING
│           ├── INSTALLER
│           ├── METADATA
│           ├── RECORD
│           ├── top_level.txt
│           └── WHEEL
├── nix-support
│  └── propagated-build-inputs
└── share
   ├── bash-completion
   │  └── completions
   │     └── fedpkg.bash
   └── zsh
      └── site-functions
         └── _fedpkg
```
