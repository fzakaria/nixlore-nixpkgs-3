From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Mon, 17 Dec 2018 19:24:41 +0000
Message-ID: <52439.c447967063@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-447967063
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-store -qR '/nix/store/wpcxxk9vgdhs416m5ggcq4vvd5f9zfd3-site-0.0.0.drv' | grep openblas
 ✘
```
My drv doesn't depend on openblas either.
