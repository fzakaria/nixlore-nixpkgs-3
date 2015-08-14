From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Fri, 14 Aug 2015 20:13:42 +0000
Message-ID: <9250.c131227703@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-131227703
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could I get some feedback and ideas about how to name the configuration tree for nixuser, please?

I will look deeply into it later.

> @nbp Can it be merged with #4594?

I think so.

The problem I wanted to avoid is that we have to edit a configuration file to add packages.

I think `nix-env` is a convenient tool for installing new packages.  But `nixuser-rebuild` only provide a NixOS like approach, which is not a user friendly CLI for installing/uninstalling packages.
