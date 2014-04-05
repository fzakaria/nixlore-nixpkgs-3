From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd user services
Date: Sat, 05 Apr 2014 18:52:28 +0000
Message-ID: <1689.c39647390@nixpkgs.nixlore.dev>
In-Reply-To: <1689@nixpkgs.nixlore.dev>
References: <1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1689#issuecomment-39647390
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have working implementation, which uses supervisord for running
services, i'm also using in production:
https://github.com/kiberpipa/nix-rehash/tree/master/nix-services
On Apr 5, 2014 7:23 PM, "Shea Levy" notifications@github.com wrote:

> Note also that @proger https://github.com/proger is working on an
> abstraction around services that might be useful here. Seems like a lot of
> people are converging on this problem :)
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1689#issuecomment-39644844
> .
