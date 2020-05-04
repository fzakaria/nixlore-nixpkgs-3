From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 11:45:13 +0000
Message-ID: <86659.c623415636@nixpkgs.nixlore.dev>
In-Reply-To: <86659@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#issuecomment-623415636
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn 

One more change and this can be merged in:

`haddock-library_1_8_0` needs to have the `hydraPlatforms = stdenv.lib.platforms.none` line removed.

Once that is done, I will merge this in.  I have confirmed that `ghcide` was able to build.
