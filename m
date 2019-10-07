From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxl: 3.8.4 -> 3.8.5
Date: Mon, 07 Oct 2019 15:24:48 +0000
Message-ID: <70636.r298213012@nixpkgs.nixlore.dev>
In-Reply-To: <70636@nixpkgs.nixlore.dev>
References: <70636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70636#pullrequestreview-298213012
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
outputs are the same as master. (even though they seem weird)

```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
https://github.com/NixOS/nixpkgs/pull/70636
1 package were build:
libxl
```
```
$ tree ./result
./result
├── include_c
│   ├── AutoFilterA.h
│   ├── AutoFilterW.h
│   ├── BookA.h
│   ├── BookW.h
│   ├── enum.h
│   ├── FilterColumnA.h
│   ├── FilterColumnW.h
│   ├── FontA.h
│   ├── FontW.h
│   ├── FormatA.h
│   ├── FormatW.h
│   ├── handle.h
│   ├── libxl.h
│   ├── setup.h
│   ├── SheetA.h
│   └── SheetW.h
├── include_cpp
│   ├── enum.h
│   ├── IAutoFilterT.h
│   ├── IBookT.h
│   ├── IFilterColumnT.h
│   ├── IFontT.h
│   ├── IFormatT.h
│   ├── ISheetT.h
│   ├── libxl.h
│   └── setup.h
├── lib
│   └── libxl.so
└── license.txt

3 directories, 27 files
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
