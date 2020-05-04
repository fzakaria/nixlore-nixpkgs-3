From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.ghcide: Fix build
Date: Mon, 04 May 2020 09:18:50 +0000
Message-ID: <86659.c623353122@nixpkgs.nixlore.dev>
In-Reply-To: <86659@nixpkgs.nixlore.dev>
References: <86659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86659#issuecomment-623353122
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I do believe I have now fixed all your concerns and all my concerns.

* Moved the lsp stuff to hackage-packages and put that in the yaml, so that it doesn‘t get lost.
* Activated hydra builds.
* figured out the use of self, so that I need to do less overrides on my own.
