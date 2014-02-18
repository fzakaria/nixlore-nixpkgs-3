From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Tue, 18 Feb 2014 16:41:12 +0000
Message-ID: <1773.c35403844@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-35403844
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, but then you can globally override and don't have to override for
each service. This is really helpfull in a case of user services where you
have to set to someting like user's home.

On Tue, Feb 18, 2014 at 5:26 PM, Eelco Dolstra notifications@github.comwrote:

> What's the use case for this? I mean, I can see why you want to override
> the state directory for a specific service (like PostgreSQL), but there
> already are options for that.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1773#issuecomment-35401984
> .
