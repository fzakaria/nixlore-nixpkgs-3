From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 18:33:17 +0000
Message-ID: <47162.c423764187@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423764187
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @etu I squashed the two commits into one, looks nicer.

Yeah, if you wouldn't do that I would before merging. Just wanted to keep track of the changes in between builds. Hence the `fixup!` :)



> I backported this and the preceding updates to 18.09 in [2625469](https://github.com/NixOS/nixpkgs/commit/262546994947a735f492ee462cb4081d04accce7)..[11aa178](https://github.com/NixOS/nixpkgs/commit/11aa1784b105d989dc040847d81b85483a1738ed) because currently php71 fails to build on darwin for 18.09.

Nice, thanks. Feels good to have working builds. And I will try to upgrade the darwin ones whenever new versions gets released :+1:
