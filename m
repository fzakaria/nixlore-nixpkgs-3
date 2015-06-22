From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update redis to 3.0.2 (now that 3 is stable, squash it into default)
Date: Mon, 22 Jun 2015 11:24:32 +0000
Message-ID: <8176.c114072483@nixpkgs.nixlore.dev>
In-Reply-To: <8176@nixpkgs.nixlore.dev>
References: <8176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8176#issuecomment-114072483
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Done

The conflict was due to another commit that updated redis:

https://github.com/NixOS/nixpkgs/commits/master/pkgs/servers/nosql/redis/3.0.nix

it was done 7 days after I opened this pull request

I think we need a better way to tackle security issues.... I opened this PR the very same day that redis-3.0.2 has been released, but since I'm not a committer I couldn't label this as `update-package` and `security`... otherwise just labelling them, and then keeping track of the label would be enough
