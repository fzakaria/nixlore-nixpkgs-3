From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2018-06-04 -> 0.6.4
Date: Sun, 17 Feb 2019 19:39:06 +0000
Message-ID: <55701.c464499380@nixpkgs.nixlore.dev>
In-Reply-To: <55701@nixpkgs.nixlore.dev>
References: <55701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55701#issuecomment-464499380
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[leo60228@leotop2:~/Dotfiles]$ nix run nixpkgs.tree -c tree $(nix-build --no-out-link '<nixpkgs>' -A multimc)
/nix/store/iymm3pdcf3622q2kwmsdj9r19n3l7v0r-multimc-unstable-2018-06-04
├── bin
│   ├── jars
│   │   ├── JavaCheck.jar
│   │   └── NewLaunch.jar
│   ├── libMultiMC_gui.so
│   ├── libMultiMC_iconfix.so
│   ├── libMultiMC_logic.so
│   ├── libMultiMC_nbt++.so
│   ├── libMultiMC_quazip.so
│   ├── libMultiMC_rainbow.so
│   ├── libMultiMC_unpack200.so
│   ├── multimc -> /nix/store/iymm3pdcf3622q2kwmsdj9r19n3l7v0r-multimc-unstable-2018-06-04/bin/MultiMC
│   └── MultiMC
├── MultiMC
├── nix-support
│   └── propagated-user-env-packages
└── share
    ├── applications
    │   └── multimc.desktop
    └── pixmaps
        └── multimc.svg

6 directories, 15 files
```
