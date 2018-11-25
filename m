From: "backsy" <backsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing nixos.way-cooler fails because of petgraph
Date: Sun, 25 Nov 2018 18:21:12 +0000
Message-ID: <50847.c441460919@nixpkgs.nixlore.dev>
In-Reply-To: <50847@nixpkgs.nixlore.dev>
References: <50847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50847#issuecomment-441460919
X-GitHub-Login: backsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was installing from arch linux Aur and ran into same errors. I edited the Cargo.toml locally to use ver 0.4.13 which resulted in a successful build. I removed the build part from the PKGBUILD to use what i built and it succeeded. Not sure its fully functional but i could use dmenu and open firefox. Terminal seems to be missing but i might be doing something wrong...
