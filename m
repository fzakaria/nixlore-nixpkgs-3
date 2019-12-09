From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: rewrite (68.2.2 -> 68.3.0)
Date: Mon, 09 Dec 2019 05:36:55 +0000
Message-ID: <75328.c563071744@nixpkgs.nixlore.dev>
In-Reply-To: <75328@nixpkgs.nixlore.dev>
References: <75328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75328#issuecomment-563071744
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before merging I want to take some of the changes of #55026 and integrate them here.

It'd be cool to also integrate the code style from there, in particular one item per line in arrays.
Not sure about removing the gtk option, but I already prefer having it on default here, maybe we should just remove it.
