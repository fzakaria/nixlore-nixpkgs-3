From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add callCabal2Nix to haskell packages
Date: Sun, 29 Jan 2017 19:20:11 +0000
Message-ID: <22191.c275938702@nixpkgs.nixlore.dev>
In-Reply-To: <22191@nixpkgs.nixlore.dev>
References: <22191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22191#issuecomment-275938702
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's used to call packages that aren't on Hackage. For example, pulling something from github and using cabal2nix on it. I use it in the default.nix of my projects so that I don't have to keep manually doing cabal2nix on my cabal file.
