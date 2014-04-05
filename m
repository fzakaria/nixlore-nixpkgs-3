From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: define defaut state dir (/var...) prefix
Date: Sat, 05 Apr 2014 22:56:18 +0000
Message-ID: <1773.c39653451@nixpkgs.nixlore.dev>
In-Reply-To: <1773@nixpkgs.nixlore.dev>
References: <1773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1773#issuecomment-39653451
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will make a pull request with `system.dataDir` avalible and used in a few
modules.
On Apr 6, 2014 12:54 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> Here: https://github.com/kiberpipa/nix-rehash/tree/master/nix-servicesBasicly nix-rehash is a library with a few functions, nix-services being
> one of them. I use this primary for distribution of development
> environments, setting `systemd.dataDir` to some temporary location.
> On Apr 6, 2014 12:08 AM, "Shea Levy" notifications@github.com wrote:
> 
> > Sure, is your user services implementation available as well?
> > 
> > ## 
> > 
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1773#issuecomment-39652212
> > .
