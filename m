From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly build GHC 7.x and some packages in the Darwin sandbox
Date: Tue, 10 Feb 2015 19:44:57 +0000
Message-ID: <6268.c73769383@nixpkgs.nixlore.dev>
In-Reply-To: <6268@nixpkgs.nixlore.dev>
References: <6268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6268#issuecomment-73769383
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Peti's haskellPackages.nix has an option `big` that enables / disables some of the packages which are build. What you're seeing is with `big = false` (it was probably true before). Also this is build on x86_64-linux, btw.
