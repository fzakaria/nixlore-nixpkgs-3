From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg21: Fix scdaemon for usb smartcards
Date: Sat, 18 Feb 2017 11:39:09 +0000
Message-ID: <22891.c280840111@nixpkgs.nixlore.dev>
In-Reply-To: <22891@nixpkgs.nixlore.dev>
References: <22891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22891#issuecomment-280840111
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm, this makes my YubiKey at least visible to scdaemon (I can’t test it with complete gnupg right now as I’m on mac, but I’m working on it).

@periklis 

> We, OSX users, have currently imho no clue why scdaemon crashes

I’m not sure what you mean, maybe you were thinking about some other issue, but the one you referred to is well-known, and the comments explain pretty clearly what is the cause and how to work it around. Of course, it is in no way related to gnupg itself.
