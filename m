From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Mon, 19 Nov 2018 02:08:48 +0000
Message-ID: <50634.c439750779@nixpkgs.nixlore.dev>
In-Reply-To: <50634@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#issuecomment-439750779
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace do I change the base branch to `staging` or wait until `staging` is merged into master?

Currently magic-wormhole is broken on master because a failure in the dependency chain.
That fix is going to be delivered to master from `staging-next`. (txaio update)

So merging this without your `txaio` bump is good for master.
