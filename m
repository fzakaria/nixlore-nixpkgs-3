From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spleen: install otf font
Date: Tue, 11 Feb 2020 19:36:59 +0000
Message-ID: <79671.c584813079@nixpkgs.nixlore.dev>
In-Reply-To: <79671@nixpkgs.nixlore.dev>
References: <79671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79671#issuecomment-584813079
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, files are there and are valid fonts - tested with ImageMagick's `display`.

```
results/spleen/share/
├── consolefonts
│   ├── spleen-12x24.psfu
│   ├── spleen-16x32.psfu
│   ├── spleen-32x64.psfu
│   ├── spleen-5x8.psfu
│   └── spleen-8x16.psfu
└── fonts
    └── misc
        ├── fonts.alias
        ├── fonts.dir
        ├── spleen-12x24.bdf
        ├── spleen-12x24.pcf
        ├── spleen-16x32.bdf
        ├── spleen-16x32.pcf
        ├── spleen-32x64.bdf
        ├── spleen-32x64.pcf
        ├── spleen-5x8.bdf
        ├── spleen-5x8.pcf
        ├── spleen-8x16.bdf
        ├── spleen-8x16.pcf
        └── spleen.otf
```
