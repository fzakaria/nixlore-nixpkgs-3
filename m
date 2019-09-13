From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.14.0 -> 1.16.1
Date: Fri, 13 Sep 2019 08:49:36 +0000
Message-ID: <68506.c531155865@nixpkgs.nixlore.dev>
In-Reply-To: <68506@nixpkgs.nixlore.dev>
References: <68506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68506#issuecomment-531155865
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would you mind looking at the patch for llpp @pSub @enzime ? bumping the package gets me to
```
building '/nix/store/bjld1ajlx4bz9p6b1zpnrhk255z032nr-fix-build-bash.patch.drv'...
building '/nix/store/b80y8dr4s7xivp6h85yqndffqz761dx8-llpp-31.drv'...
unpacking sources
unpacking source archive /nix/store/108fgxx0k26n81pg1hz61z324nrsihaa-llpp
source root is llpp
patching sources
applying patch /nix/store/8fv6cs6sc5p4lkxfvi082a69fvmqxdkr-fix-build-bash.patch
patching file build.bash
Hunk #2 succeeded at 226 (offset 3 lines).
Hunk #3 succeeded at 280 (offset 3 lines).
configuring
building
make: *** No rule to make target 'libs'.  Stop.
make: Entering directory '/build/llpp/build/mupdf'
make: *** No rule to make target 'libs'.  Stop.
make: Leaving directory '/build/llpp/build/mupdf'
make: *** No rule to make target 'libs'.  Stop.
./build.bash: line 44: build/mupdf/build/native/libmupdf.a.past: No such file or directory
no program to fetch remote urls found
```

@bosu @danielfullmer same for k2pdfopt ? it breaks with the mupdf update
