From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: 0.6.4 -> 0.6.6
Date: Mon, 29 Jul 2019 11:06:13 +0000
Message-ID: <65550.c515947647@nixpkgs.nixlore.dev>
In-Reply-To: <65550@nixpkgs.nixlore.dev>
References: <65550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65550#issuecomment-515947647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. This is how the directory structure looks with this PR applied:

```
result/
├── bin
│   └── multimc
├── lib
│   ├── libMultiMC_gui.so
│   ├── libMultiMC_iconfix.so
│   ├── libMultiMC_logic.so
│   ├── libMultiMC_nbt++.so
│   ├── libMultiMC_quazip.so
│   ├── libMultiMC_rainbow.so
│   └── libMultiMC_unpack200.so
└── share
    ├── applications
    │   └── multimc.desktop
    ├── multimc
    │   └── jars
    │       ├── JavaCheck.jar
    │       └── NewLaunch.jar
    └── pixmaps
        └── multimc.svg

7 directories, 12 files
```
