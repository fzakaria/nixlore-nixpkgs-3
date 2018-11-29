From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Thu, 29 Nov 2018 15:37:58 +0000
Message-ID: <51229.c442878659@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#issuecomment-442878659
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch might still be needed:

```ShellSession
$ exa -T result/
result
├── bin
│  ├── fedpkg
│  └── fedpkg-stage
├── lib
│  └── python2.7
│     └── site-packages
│        ├── etc
│        │  ├── bash_completion.d
│        │  │  └── fedpkg.bash
│        │  └── rpkg
│        │     ├── fedpkg-stage.conf
│        │     └── fedpkg.conf
│        ├── fedpkg
│        │  ├── __init__.py
│        │  ├── __init__.pyc
│        │  ├── __main__.py
│        │  ├── __main__.pyc
│        │  ├── cli.py
│        │  ├── cli.pyc
│        │  ├── lookaside.py
│        │  └── lookaside.pyc
│        ├── fedpkg-1.29.dist-info
│        │  ├── COPYING
│        │  ├── INSTALLER
│        │  ├── METADATA
│        │  ├── RECORD
│        │  ├── top_level.txt
│        │  └── WHEEL
│        └── usr
│           └── share
│              └── zsh
│                 └── site-functions
│                    └── _fedpkg
└── nix-support
   └── propagated-build-inputs
```
