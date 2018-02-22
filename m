From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jupyter: add ijavascript kernel
Date: Thu, 22 Feb 2018 18:47:26 +0000
Message-ID: <35290.c367780839@nixpkgs.nixlore.dev>
In-Reply-To: <35290@nixpkgs.nixlore.dev>
References: <35290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35290#issuecomment-367780839
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded it to a Node 8 package because a user probably wants the latest feature in the REPL.

> Just got me thinking, if we start adding a lot of different kernels, we might want to make them disabled by default and add an override flag to make them enabled?

Agreed, but I lack the Nix knowledge to know how.
