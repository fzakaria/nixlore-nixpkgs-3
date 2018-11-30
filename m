From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gandi-cli: 0.19 -> 1.3
Date: Fri, 30 Nov 2018 21:28:23 +0000
Message-ID: <51284.c443345046@nixpkgs.nixlore.dev>
In-Reply-To: <51284@nixpkgs.nixlore.dev>
References: <51284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51284#issuecomment-443345046
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You should probably look over https://github.com/Gandi/gandi.cli/blob/master/setup.py and also see if the tests are appropriate now.
> 
> They are not, tests still call the API and fail because of it.
> 
> > At a glance, I can see that they have python3 support.
> > So I think we should default to that with `python3Packages`.
> 
> Done.

Sounds good.

Testing the build here.

@GrahamcOfBorg build gandi-cli
