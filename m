From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.5.2 -> 2.5.3
Date: Fri, 23 Aug 2019 14:47:50 +0000
Message-ID: <67306.c524343828@nixpkgs.nixlore.dev>
In-Reply-To: <67306@nixpkgs.nixlore.dev>
References: <67306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67306#issuecomment-524343828
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt it is upstreamable though.

I'm aware of that. I figured that it's the best solution for now to add a simple patch which explicitly copies dbus configs to a store dir as Nix(OS) doesn't allow to imperatively alter global directories :) 

Will fix the review comment of @worldofpeace, then this should be good to go.
