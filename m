From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] node packages: pg, connect, sjcl, ng-di, request, socket.io, bluebird, sodium, vhost
Date: Sun, 26 Oct 2014 20:15:33 +0000
Message-ID: <4271.c60530467@nixpkgs.nixlore.dev>
In-Reply-To: <4271@nixpkgs.nixlore.dev>
References: <4271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4271#issuecomment-60530467
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually generate package.nix from package.json using npm2nix and then it
automatically creates default.nix, which will build your node package if
you use nix-build.

Nodejs has so many packages and so many versions of packages, that putting
all in nixpkgs is overhead, so i'm asking if you really have use-case you
need them in nixpkgs(for example, that you use them often and don't want to
have package.json?)
On Oct 26, 2014 10:09 PM, "Alexander Kjeldaas" notifications@github.com
wrote:

> I use this set of packages in my project, so I wanted to upstream them to
> nixpkgs to avoid the inevitable merge.
> 
> I am thinking that if I need them, maybe someone else does too.
> 
> On Sun, Oct 26, 2014 at 8:56 PM, Jaka Hudoklin notifications@github.com
> wrote:
> 
> > I know we don't have any policy what to include, so it's ok, i just
> > wonder
> > why you need them in nixpkgs?
> > On Oct 26, 2014 9:56 PM, jakahudoklin@gmail.com wrote:
> > 
> > What is the reason having node packages mainly used as libs in nixpkgs?
> > On Oct 26, 2014 9:18 PM, "lethalman" notifications@github.com wrote:
> > 
> > See the travis failure. Probably "socket" has been recently renamed or
> > such.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/4271#issuecomment-60528469.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/4271#issuecomment-60529797.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4271#issuecomment-60530221.
