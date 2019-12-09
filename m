From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 18:43:12 +0000
Message-ID: <75328.c563374611@nixpkgs.nixlore.dev>
In-Reply-To: <75328@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#issuecomment-563374611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be cool to also integrate the code style from there, in particular one item per line in arrays.

I agree the style does have some advantages, but to me it takes a bit too much space typically and I personally prefer to group them a bit.  BTW, that PR did this only for `*Inputs` and not for the function parameters; I assume you'd want to apply one-item-per-line in there as well, as that's what I see in gnome expressions.

_In any case, I don't care much and I want to avoid spending noticeable amount of time on bikeshedding discussions._
