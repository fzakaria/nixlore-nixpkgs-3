From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 17 Nov 2017 23:00:51 +0000
Message-ID: <31150.c345388831@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-345388831
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92's `crateOverrides` idea sounds really good to me. I'd like to see that adopted so that foreign deps and other assorted package tweaks can be managed in a maintainable fashion, paving the way for this to be used as the universal solution to packaging rust code in nixpkgs.
