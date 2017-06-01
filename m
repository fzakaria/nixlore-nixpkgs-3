From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Thu, 01 Jun 2017 22:53:10 +0000
Message-ID: <25898.c305642616@nixpkgs.nixlore.dev>
In-Reply-To: <25898@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#issuecomment-305642616
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I reworked how requirments are generated and how they are used in order to minimize manual actions to facilitate the upgrade of this package. I use a patched version of pypi2nix to generate a clean file. I'm currently discussing with pypi2nix maintainers to see how this could be integrated...
The way the pipy2nix file is generated could be largely improved but I would prefer to let these works for future PR:)
So please consider this PR as WIP until we have some news from pypi2nix.
