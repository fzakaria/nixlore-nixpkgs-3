From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Sun, 18 Feb 2018 00:49:19 +0000
Message-ID: <35075.c366483401@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366483401
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, I'm yet unsure myself. The more I think about it the less I like the "lazy `fetchurl`" patch. Maybe I'll completely change the approach there. Will see in the next couple of days.

Would be nice if somebody comfortable with networking looked at #27688. Wink, wink :)
I would love it to be merged before 18.03.
