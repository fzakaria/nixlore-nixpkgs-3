From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs default version / outdated nodejs
Date: Fri, 19 Feb 2016 08:50:13 +0000
Message-ID: <13103.c186120375@nixpkgs.nixlore.dev>
In-Reply-To: <13103@nixpkgs.nixlore.dev>
References: <13103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186120375
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe Node.js 4.3.x is the LTS version whereas 5.x are feature
releases. I still use 4.x for most of my projects.

I don't know what policy is best but making the LTS release the default
wouldn't sound so bad to me.

Moreover, I have no clue in what direction the 5.x branch would go. Maybe
they will do another major npm change that will break things.
Op 19 feb. 2016 08:51 schreef "Tobias Pflug" notifications@github.com:

> @zimbatm https://github.com/zimbatm I am interested in having a more up
> to date/usable nodejs integration in nix but I lack the experience to drive
> it myself. I am however very willing to invest time.
> 
> I started to look into https://github.com/adnelson/nixfromnpm which in my
> opinion should replace npm2nix because it does a way better job.
> 
> So is someone with enough experience available to step in and advise what
> possible steps about updating nodejs packages would be ? You @zimbatm
> https://github.com/zimbatm ? :)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186107288.
