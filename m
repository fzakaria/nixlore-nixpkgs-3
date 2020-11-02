From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Mon, 02 Nov 2020 04:45:54 +0000
Message-ID: <79303.c720233111@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-720233111
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to copy one such instance of `NIX_CFLAGS_COMPILE` it is so absolutely widespread that it appears to be a "dominant" pattern.

```console
$ rg 'NIX_CFLAGS_COMPILE' | wc -l
705
```
