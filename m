From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "unrar" license is not correct
Date: Sun, 03 Jan 2016 00:18:53 +0000
Message-ID: <12084.c168443502@nixpkgs.nixlore.dev>
In-Reply-To: <12084@nixpkgs.nixlore.dev>
References: <12084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12084#issuecomment-168443502
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC our gcc has flags to enable Objective C, only I'm afraid they may be rotten.

Oh, I actually spent an hour or so doing just that.

I soon found myself packaging the abomination that is GNUstep, just to get error messages about missing header files that should have been included with the shiny new gc(obj)c.

I noped out of there pretty quickly and regret trying.
