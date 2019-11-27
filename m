From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use hiPrio (fix #71300)
Date: Wed, 27 Nov 2019 20:32:01 +0000
Message-ID: <74358.c559241596@nixpkgs.nixlore.dev>
In-Reply-To: <74358@nixpkgs.nixlore.dev>
References: <74358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74358#issuecomment-559241596
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and it doesn't fix anything for me.

Here is what I did:

```
$ git remote add filalex77 git@github.com:filalex77/nixpkgs.git
$ git fetch filalex77
$ git checkout --track filalex77/71300-alacritty-terminfo-override
$ sudo nixos-rebuild switch -I nixpkgs=.
```
