From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: '-fno-strict-overflow'-warnings litter certain builds on darwin
Date: Sun, 29 Apr 2018 21:43:52 +0000
Message-ID: <39687.c385284319@nixpkgs.nixlore.dev>
In-Reply-To: <39687@nixpkgs.nixlore.dev>
References: <39687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39687#issuecomment-385284319
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. It seems the flag *should* actually be accepted by clang. I don't know why these warnings keep turning up though.
