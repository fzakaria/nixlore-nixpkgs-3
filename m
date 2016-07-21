From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libixp-hg: refactor to fetchurl as fetchg broke
Date: Thu, 21 Jul 2016 20:05:31 +0000
Message-ID: <17155.c234367647@nixpkgs.nixlore.dev>
In-Reply-To: <17155@nixpkgs.nixlore.dev>
References: <17155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17155#issuecomment-234367647
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, but if I don't do it, I get:

```
these derivations will be built:
  /nix/store/ja6yglxp2wdl4vn60mix8qd24sa079d8-wmii-hg-2012-12-09.drv
building path(s) ‘/nix/store/lvqv7rp50r8wvwlqaskpci0n2851gn3w-wmii-hg-2012-12-09’
unpacking sources
unpacking source archive /nix/store/qb4d8ni8p525xdjhsi7ni7pi91iz1q3f-source-archive.zip
do not know how to unpack source archive /nix/store/qb4d8ni8p525xdjhsi7ni7pi91iz1q3f-source-archive.zip
builder for ‘/nix/store/ja6yglxp2wdl4vn60mix8qd24sa079d8-wmii-hg-2012-12-09.drv’ failed with exit code 1
error: build of ‘/nix/store/ja6yglxp2wdl4vn60mix8qd24sa079d8-wmii-hg-2012-12-09.drv’ failed
```
