From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fix gi vte haskell pkg
Date: Mon, 06 Aug 2018 13:25:39 +0000
Message-ID: <44529.c410706850@nixpkgs.nixlore.dev>
In-Reply-To: <44529@nixpkgs.nixlore.dev>
References: <44529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44529#issuecomment-410706850
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, after looking around the files under `/pkgs/development/haskell-modules`, it looks like what I actually want to do is update the settings for the gi-vte package in `pkgs/development/haskell-modules/configuration-nix.nix`.

That is just what I've done in the most recent commit.  Could you take a look over this and let me know if it looks alright?
