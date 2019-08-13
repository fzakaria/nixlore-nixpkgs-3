From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ipdb: 0.12 -> 0.12.2
Date: Tue, 13 Aug 2019 07:25:25 +0000
Message-ID: <66085.c520721270@nixpkgs.nixlore.dev>
In-Reply-To: <66085@nixpkgs.nixlore.dev>
References: <66085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66085#issuecomment-520721270
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I cannot reproduce that. The trace seems really odd as well, with the `ipdb` suddenly importing from the 3.7 ipdb. Does the `nix-shell` add *all* items it reviewed to it? In that case these issues are to be expected. It is best to run executables directly from the store instead of through `nix-shell`.
