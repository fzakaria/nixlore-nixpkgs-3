From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Mon, 07 Aug 2017 13:51:53 +0000
Message-ID: <27994.c320669299@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-320669299
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that would have been the `fetchNixpkgs` @LnL7 had proposed (https://github.com/NixOS/nixpkgs/pull/26802), but that's IFD as @domenkozar pointed out. The proper solution is to use `fetchTarball` from Nix 1.12 which uses a hash (https://github.com/NixOS/nix/pull/1382).
