From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Tue, 24 Dec 2019 23:21:01 +0000
Message-ID: <57477.c568810282@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-568810282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just yesterday I brainstormed some ideas for a NixOS module rewrite with performance (and security) in mind which could solve this problem. It would also be *almost* backwards compatible and integrate well with [Flakes](https://github.com/NixOS/rfcs/pull/49) too. It would take a while to implement however, not sure how I can find the time for it. I think such a rewrite might be our best bet of fixing this unfortunately.
