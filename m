From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Sat, 09 Jun 2018 11:01:04 +0000
Message-ID: <40587.c395960212@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-395960212
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we should not have all crate versions in nixpkgs and I also thought about having a list of packages that is used to generate all packages.
Carnix would then need to create one "lockfile" per package one can import the package from and a big crates-io.nix file that is shared across all packages.
All rust packages that are built that way would then be located into the same directory.
