From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Mon, 06 Aug 2018 08:35:45 +0000
Message-ID: <44529.c410631469@nixpkgs.nixlore.dev>
In-Reply-To: <44529@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#issuecomment-410631469
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peti, thanks for taking a look at this PR.

I did see the note at the top of `hackage-packages.nix`, but I didn't see any instructions on how to change the contents of the `hackage-packages.nix` file.  I'm guessing that I need to edit some other file that is used to generate the `hackage-packages.nix`.  I need to make sure the `gi-vte` package uses the `vte` system library from Gnome 3.

However, I couldn't figure out which file I actually need to edit.  Could you point me in the right direction?  Or even link me to some documentation that explains the process of editing the Haskell stuff?
