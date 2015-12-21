From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Mon, 21 Dec 2015 14:59:29 +0000
Message-ID: <11503.c166324154@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-166324154
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > there're no descriptions and licenses there, which is not that good.
> 
> I'm not sure how to get the license information out of the packages; I'll have to investigate further.

As a simple hack, I would just concat all the source and documentation
files, remove all the spaces and '\n's and grep for literal texts
(transformed the same way) of all common licenses.

> In the past, I have gotten description information from the packages, but Nix doesn't have full Unicode support, so it could not read all the descriptions. I removed them rather than trying to work around the problem, but I can see what it would take to fix Nix's Unicode support.

Can't you just replace (or just drop) non-ASCII characters with
something else there?
