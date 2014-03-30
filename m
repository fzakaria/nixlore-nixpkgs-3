From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Sun, 30 Mar 2014 16:11:13 +0000
Message-ID: <1903.c39029629@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-39029629
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently i'm waiting for garbas to refract input json format parser, i
have a few more bugs, then i will try to package most of the packages we
currently have with pypi2nix
On Mar 30, 2014 6:08 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> It's not real solution, since it does not do dependency handling. It's
> just a helper tool that copies metadata.
> On Mar 9, 2014 8:41 PM, "Domen Kožar" notifications@github.com wrote:
> 
> > Putting versions in names won't work. It kills nix ability to handle
> > updates. Instead I'd suggest each package has an alias if multiple packages
> > need to be supported. For example alias: "django_1_4"
> > 
> > —
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37136510
> > .
