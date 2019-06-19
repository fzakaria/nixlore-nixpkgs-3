From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aerc puts store references into the default config
Date: Wed, 19 Jun 2019 07:51:46 +0000
Message-ID: <63499.c503449395@nixpkgs.nixlore.dev>
In-Reply-To: <63499@nixpkgs.nixlore.dev>
References: <63499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63499#issuecomment-503449395
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's part of the build
https://git.sr.ht/~sircmpwn/aerc/tree/master/config/aerc.conf.in#L77

A level of function and structure would probably need to be changed to remove this.

Probably a good bug to report at https://todo.sr.ht/~sircmpwn/aerc2.
This wouldn't just be a problem for nix.
