From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pex: 1.5.3 -> 1.6.0
Date: Wed, 02 Jan 2019 23:30:17 +0000
Message-ID: <53206.c451017476@nixpkgs.nixlore.dev>
In-Reply-To: <53206@nixpkgs.nixlore.dev>
References: <53206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53206#issuecomment-451017476
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `pants` needs an update also, but it looks like they changed a lot of things.
It currently doesn't build because of a version pin that didn't get bumped when the dep in nixpkgs got bumped. 

I couldn't get either `pex` or `pants` to execute so this looks broken.
