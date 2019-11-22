From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Fri, 22 Nov 2019 23:21:47 +0000
Message-ID: <72125.c557730775@nixpkgs.nixlore.dev>
In-Reply-To: <72125@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#issuecomment-557730775
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar So the idea here is that teams are special groups of maintainers that have shared responsibility, ownership, and accountability. They've like maintainers but they operate more collectively, and there's a usually an ongoing internal discourse and larger infrastructures to be accountable for.

I don't think this makes `teams` a different meta attribute, just a different type of maintainer. 
And maintainers list should  should be taught groups as you said.

I do think this could be useful right away, it's just when ofborg requests reviews it'll be as individuals.
But people can still read the source description of `teams`. Phase two as described is a good idea.
