From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: add missing system.extraDependencies
Date: Sat, 17 Nov 2018 11:58:18 +0000
Message-ID: <50392.c439611377@nixpkgs.nixlore.dev>
In-Reply-To: <50392@nixpkgs.nixlore.dev>
References: <50392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50392#issuecomment-439611377
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog: if I do that, it won't even evaluate (type check fails).  What I pushed seems to work as expected in the headless test and my desktop config (I did check before pushing).

I don't know the module system well;  I tried to defer default definition into `config =`, but that seems not sufficient without further hacks, though that might be the best approach to try.  (I can have a look in the evening and/or tomorrow.)
