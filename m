From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Login prompt appears over the status text while loading
Date: Mon, 14 Oct 2013 12:15:47 +0000
Message-ID: <1074.c26251322@nixpkgs.nixlore.dev>
In-Reply-To: <1074@nixpkgs.nixlore.dev>
References: <1074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1074#issuecomment-26251322
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to order only getty@1 after multi-user.target?

On Oct 14, 2013, at 6:46, Eelco Dolstra notifications@github.com wrote:

> This can be fixed by ordering getty@.service after multi-user.target, but that has the downside that it may take a long time for the login prompt to appear.
> 
> —
> Reply to this email directly or view it on GitHub.
