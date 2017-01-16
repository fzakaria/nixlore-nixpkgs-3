From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Mon, 16 Jan 2017 11:52:03 +0000
Message-ID: <20637.c272842042@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-272842042
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rewritten [`yarn2nix`](https://github.com/moretea/yarn2nix). It is able to build packages with dependencies that are in the default registry properly.

I'm abusing the offline cache feature of yarn by generating a directory with `$package-$version.tgz` files downloaded via Nix.

@zimbatm @offlinehacker @wmertens @phanimahesh could you take a look? I gathered that you are packaging node apps.
