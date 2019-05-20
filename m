From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: readline does not install pkgconfig files.
Date: Mon, 20 May 2019 18:00:23 +0000
Message-ID: <61750.c494090357@nixpkgs.nixlore.dev>
In-Reply-To: <61750@nixpkgs.nixlore.dev>
References: <61750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61750#issuecomment-494090357
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However `readline80` does. (`readline` is `6.3p08`)
```
❯ tree result-dev                                            ~/Code/nix/nixpkgs
result-dev
├── include
│   └── readline
│       ├── chardefs.h
│       ├── history.h
│       ├── keymaps.h
│       ├── readline.h
│       ├── rlconf.h
│       ├── rlstdc.h
│       ├── rltypedefs.h
│       └── tilde.h
├── lib
│   └── pkgconfig
│       └── readline.pc
└── nix-support
    └── propagated-build-inputs
```

Perhaps that's the version you want?
