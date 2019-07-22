From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fxlinuxprint: init at 1.1.2-1
Date: Mon, 22 Jul 2019 05:34:20 +0000
Message-ID: <65196.c513646522@nixpkgs.nixlore.dev>
In-Reply-To: <65196@nixpkgs.nixlore.dev>
References: <65196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65196#issuecomment-513646522
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in 68012d74369cbc7ba1c7db0b947b193a17e8ae1a

```
% tree /nix/store/l4pnni4crw0rv3ykcyyq0hrrxgpdyp25-fxlinuxprint-1.1.2-1
/nix/store/l4pnni4crw0rv3ykcyyq0hrrxgpdyp25-fxlinuxprint-1.1.2-1
├── etc
│   └── cups
│       ├── mimefx.convs
│       └── mimefx.types
├── lib
│   └── cups
│       └── filter
│           ├── pdftopdffx
│           ├── pdftopjlfx
│           └── pstopdffx
└── share
    └── cups
        └── model
            └── fxlinuxprint.ppd.gz

8 directories, 6 files
```
