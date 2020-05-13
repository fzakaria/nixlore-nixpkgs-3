From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Wed, 13 May 2020 06:48:12 +0000
Message-ID: <86242.c627783597@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-627783597
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks for the tip. However I think that `/var/lib/ipfs` was already the default as that's where I saw that I was on v7 and after the upgrade I got to v9.

I think that the issue is that by running the ipfs service we should just have the ipfs-migrator installed just in case we need an upgrade.
