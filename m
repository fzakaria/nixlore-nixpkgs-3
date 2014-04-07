From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Mon, 07 Apr 2014 15:20:59 +0000
Message-ID: <2160.c39743662@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39743662
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also by removing cgminer we break nixos module we have.
On Apr 7, 2014 5:05 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> So if i pass correct parameters to curl and hack the download of unfree
> package without requireFile, then it's ok?
> On Apr 7, 2014 5:03 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:
> 
> > What's wrong with requireFile? I don't see removing packages as solution,
> > i use some of this things in production.
> > On Apr 7, 2014 4:58 PM, "Shea Levy" notifications@github.com wrote:
> > 
> > > +1 for that. Do you think it makes sense to put broken or WIP stuff in
> > > the same repo? I think a repo for "stuff with no expectation of anything
> > > working or being the right thing but still might be useful to share" in
> > > general would be nice.
> > > 
> > > ## 
> > > 
> > > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39740614
> > > .
