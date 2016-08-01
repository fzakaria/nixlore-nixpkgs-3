From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rustcBeta: Fix build
Date: Mon, 01 Aug 2016 11:03:03 +0000
Message-ID: <17316.c236551690@nixpkgs.nixlore.dev>
In-Reply-To: <17316@nixpkgs.nixlore.dev>
References: <17316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17316#issuecomment-236551690
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny i can confirm that

``` shell
cltbld@t-yosemite-r7-0003.test.releng.scl3.mozilla.com tmptmp]$ ./../tmp/bin/cargo build
    Updating registry `https://github.com/rust-lang/crates.io-index`
Segmentation fault: 11
```
