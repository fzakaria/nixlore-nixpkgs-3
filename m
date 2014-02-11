From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Tue, 11 Feb 2014 03:15:49 +0000
Message-ID: <1375.c34723031@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-34723031
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can of course keep builder function in separate file, but i think coins
need to be in one file and not in all-packages.nix
On Feb 11, 2014 4:11 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> I don't really see the problem, look in python-packages.nix, or in
> all-pacages.nix, they are quite managable and they have a lot of stuff in
> them.
> On Feb 11, 2014 2:14 AM, "James Cook" notifications@github.com wrote:
> 
> > @offlinehacker https://github.com/offlinehacker, I'd personally prefer
> > to keep build_bitcoin separate (give it its own file and list it in
> > all-packages.nix) but besides that I'm indifferent on both issues.
> > 
> > My reason: if build_bitcoin is not separated, it might be hard to
> > separate it in the future. So if people start adding lots of altcoins (not
> > that unlikely) it will be hard to untangle the mess in the future.
> > 
> > By the way, I noticed freicoin is already merged to master. Let's get
> > this moving :-)
> > 
> > ## 
> > 
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1375#issuecomment-34717337
> > .
