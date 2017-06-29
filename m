From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Thu, 29 Jun 2017 20:35:50 +0000
Message-ID: <26924.c312097296@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-312097296
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to rebase tomorrow.

Regarding the comment about the use case: I was trying to say that maybe we should remove the  `build-vm-legacy.nix` file, since it won't be used anymore after your changes, no?

Nice work on detecting the appropriate VM for any given image by the way. Something similar was also present in the pharo launcher (or still is?) when the migration from cog to spur happened.
