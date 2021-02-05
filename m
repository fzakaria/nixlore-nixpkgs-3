From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 05 Feb 2021 14:29:04 +0000
Message-ID: <87903.c774066091@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-774066091
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Once you do option 3 I don't see the point of having automatic package generation
> 
> The point is that we don't have to updated releases and hashes by hand.

I actually tried quite hard to get this working recently [here](https://github.com/alexarice/all-agda) but was stopped by a few things that made it easier to just do manually. If I remember correctly the main issues were that it wasn't immediately clear what was the latest version for some packages and there also seemed to be no way to figure out what what packages worked with each versions. That said I was trying to do something that mapped versions of packages to the appropriate version of agda.

I did even try to hack around with the python code a bit but didn't get very far. If you have any ideas I'd be happy to hear about them
