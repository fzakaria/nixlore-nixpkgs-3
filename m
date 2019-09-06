From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Fri, 06 Sep 2019 10:55:03 +0000
Message-ID: <68175.c528809407@nixpkgs.nixlore.dev>
In-Reply-To: <68175@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#issuecomment-528809407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/68123#issuecomment-528795888. We should switch the launchers license from `unfreeRedistributable` (which [never actually worked](https://github.com/NixOS/nixpkgs/pull/47237) anyways) to `unfree`. And we can't fetch from flatpack because what they're doing isn't technically legal.

For the icon, @peterix indicated an offer to put it at an official url for grabs.
