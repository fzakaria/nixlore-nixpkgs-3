From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `buildTools = [ ghcjs ];` results in file permission error
Date: Sat, 12 Sep 2015 01:51:11 +0000
Message-ID: <9802.c139701579@nixpkgs.nixlore.dev>
In-Reply-To: <9802@nixpkgs.nixlore.dev>
References: <9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9802#issuecomment-139701579
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake, this has nothing to do with Stack. Just having `buildTools = [ pkgs.haskell.compiler.ghcjs ];` is enough to trigger the collision error (even with a fresh install of Nix, and `nix-shell` being the first Nix command ever run).
