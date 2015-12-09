From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll doesn't seem to work
Date: Wed, 09 Dec 2015 17:59:11 +0000
Message-ID: <11564.c163340733@nixpkgs.nixlore.dev>
In-Reply-To: <11564@nixpkgs.nixlore.dev>
References: <11564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11564#issuecomment-163340733
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, but it still seems like the dispatcher chosen should be represented in the expression and not via environment at runtime, right? I can make the change if interested parties agree on that.

> On Dec 9, 2015, at 12:42, zimbatm notifications@github.com wrote:
> 
> execjs is just a dispatcher to one of the compatible JavaScript engines but you need at least one. The nodejs-one is really the most stable in my experience.
> 
> ―
> Reply to this email directly or view it on GitHub.
