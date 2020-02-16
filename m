From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-gc: remove package
Date: Sun, 16 Feb 2020 15:19:46 +0000
Message-ID: <80237.c586718610@nixpkgs.nixlore.dev>
In-Reply-To: <80237@nixpkgs.nixlore.dev>
References: <80237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80237#issuecomment-586718610
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kind of disagree with the argument that wasm-gc is now unnecessary (the rust compiler is not the only one), but my use case is indeed solved without it now, I don't know how many other users of it there are nowadays, and the repo is archived and thus officially unmaintained… so I'm totally ok with removing this from nixpkgs!
