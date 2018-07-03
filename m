From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add `pkgs.haskell.lib.packagesFromDirectory` utility
Date: Tue, 03 Jul 2018 23:00:52 +0000
Message-ID: <42923.c402315554@nixpkgs.nixlore.dev>
In-Reply-To: <42923@nixpkgs.nixlore.dev>
References: <42923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42923#issuecomment-402315554
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriel439 good point. I'm using a little hack to collect self-defined attributes in my overlay for `release.nix`, which causes `release.nix` to be strict in all overlay attributes. I guess it is somewhat unlikely that others do the same because ... the hack relies on laziness. I should write about it :)
