From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Mon, 11 May 2020 01:09:35 +0000
Message-ID: <86376.c626421109@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-626421109
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I have my own tool (I'll push it to sr.ht once I have time) that is doing this migration. Most of it is automated, some stuff required some hand modifications.

I rebased on master + everything appears to be modified + building except jx and tinygo (which appear to be the 2 most complicated packages we build).

I think we can merge as in and follow up with the fixes for them, unless warnings on master are frowned upon - please advise.
