From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fxlinuxprint: init at 1.1.2-1
Date: Sun, 21 Jul 2019 17:20:11 +0000
Message-ID: <65196.r264546553@nixpkgs.nixlore.dev>
In-Reply-To: <65196@nixpkgs.nixlore.dev>
References: <65196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65196#pullrequestreview-264546553
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tree Output
```
├── etc
│   └── cups
│       ├── mimefx.convs
│       └── mimefx.types
├── lib
│   └── cups
│       └── filter
│           ├── pdftopdffx
│           ├── pdftopjlfx
│           └── pstopdffx
└── share
    ├── cups
    │   └── model
    │       └── fxlinuxprint.ppd.gz
    ├── doc
    │   └── fxlinuxprint
    │       ├── changelog.Debian.gz
    │       └── copyright
    └── ppd
        └── FujiXerox

12 directories, 8 files
```
Do we really need to install the stuff at `share/doc`? Doesn't look like useful docs.
