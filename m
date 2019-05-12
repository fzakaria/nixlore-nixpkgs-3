From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaxmlparser: 0.3.13 -> 0.3.15
Date: Sun, 12 May 2019 02:15:54 +0000
Message-ID: <61289.c491558491@nixpkgs.nixlore.dev>
In-Reply-To: <61289@nixpkgs.nixlore.dev>
References: <61289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61289#issuecomment-491558491
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ma27 
> > It appears they removed a feature in this release [appknox/pyaxmlparser@533942b](https://github.com/appknox/pyaxmlparser/commit/533942b). Are we sure that's good for stable?
> 
> Ouch, you're totally right, sorry! I just had a short look at the history to check if there are some interesting fixes, but totally missed that :/
> 
> I'll be more careful next time about that, even semver says about 0.x releases that "Anything may change at any time." (https://semver.org/#semantic-versioning-specification-semver)

Yeah, and I think when there's packages like that on stable we can just keep them frozen or backport if needed, since they're not stable yet.

> @risicle 
> Even supposed "bugfix" releases need some scrutiny in my experience, as many authors only realize what's a breaking change after it's released.

Right, and especially here there isn't a changelog just commits to look through.
