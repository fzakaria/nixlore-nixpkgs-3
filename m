From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-zip not found in nix-prefetch-scripts on macos
Date: Mon, 27 Feb 2017 06:32:46 +0000
Message-ID: <23230.c282639352@nixpkgs.nixlore.dev>
In-Reply-To: <23230@nixpkgs.nixlore.dev>
References: <23230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23230#issuecomment-282639352
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like: 97fc806a7b40babe7872bdb5cb1361bd7f8c2b3f deprecated it recently by `nix-prefetch-url`. But we probably should also mentioned that in the changelog for 17.03.
