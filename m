From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove travis builds.
Date: Sat, 05 Nov 2016 11:30:47 +0000
Message-ID: <18376.c258605958@nixpkgs.nixlore.dev>
In-Reply-To: <18376@nixpkgs.nixlore.dev>
References: <18376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18376#issuecomment-258605958
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time we have a mass rebuild it happens, Travis can't rebuild ghc8 to build the NixOS manual (pandoc).

I think travis-ci does some good for us at the moment, but hopefully we'll have https://github.com/expipiplus1/hercules usable soon as new Hydra API that will allow us to add PRing functionality.
