From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Tue, 10 Dec 2019 00:31:32 +0000
Message-ID: <75328.c563503993@nixpkgs.nixlore.dev>
In-Reply-To: <75328@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#issuecomment-563503993
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree the style does have some advantages, but to me it takes a bit too much space typically and I personally prefer to group them a bit. BTW, that PR did this only for *Inputs and not for the function parameters; I assume you'd want to apply one-item-per-line in there as well, as that's what I see in gnome expressions.

Yeah, this happens to be how we've chosen to go about things in gnome expressions.
And using `nixpkgs-fmt`, I really value diff-ability. Even if the files are long.
