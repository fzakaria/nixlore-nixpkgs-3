From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Fri, 13 Dec 2013 10:57:21 +0000
Message-ID: <1375.c30501399@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-30501399
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw namecoin does not build yet, but that's not that important.
On Dec 13, 2013 11:54 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> Well, there's almost no difference betwene these packages(they are just
> mutations of satoshi bitcoin implementation), they use the same builder
> function and there can optionally be added other altcoins. So i think it's
> quite right to keep them in bitcoin.
> On Dec 13, 2013 11:48 AM, "Domen Kožar" notifications@github.com wrote:
> 
> > Maybe we should split those into separate packages, or is there a reason
> > to keep them in the same file?
> > 
> > —
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1375#issuecomment-30500878
> > .
