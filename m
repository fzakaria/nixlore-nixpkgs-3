From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Mon, 11 May 2020 07:44:44 +0000
Message-ID: <86242.c626531354@nixpkgs.nixlore.dev>
In-Reply-To: <86242@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#issuecomment-626531354
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any background in IPFS or IPFS on NixOS, I just played around with it a bit in the last weeks.

From what I got from the nixpkgs git log and issues and the IPFS Migration Tool README:
- auto migrate was disabled in the IPFS Service in NixOS about 3 years ago.
- There seems to have version updated in the NixOS IPFS package during that 3 years. I did not find anything about that in the release notes.

Also there's a ticket that the IPFS test seems to be broken (#74000) which might be nice to have for this kind of feature.
