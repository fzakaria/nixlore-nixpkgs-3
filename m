From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Wed, 23 Dec 2026 20:44:33 +0000
Message-ID: <605737.c8008184955@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#issuecomment-8008184955
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223204433.EaZhH8U5_1JzJFSUQtvt5b438AAVwd4MLaV099gfegQ@z>

@niklaskorz I've split the NixOS modules into separate commits (jujutsu is so cool for this!) and squashing the fixes into the package commits, I'm running the tests locally before pushing.

> knot-v1.21.0 with private repo support has been tagged: https://tangled.org/tangled.org/core/tags/knot-v1.21.0
> 
> That also means knot tags are separate from other tangled tags now, I guess 😅

Just when I had pushed all the changes :sweat_smile: I imagine that spindle will have a spindle-x.y.z tag, but it seems to me that bobbin is quite coupled to knot, so I guess it's worth packaging both from the same tag.
