From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of pandoc-placetable fails
Date: Sun, 17 Nov 2019 08:21:57 +0000
Message-ID: <73392.c554723763@nixpkgs.nixlore.dev>
In-Reply-To: <73392@nixpkgs.nixlore.dev>
References: <73392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73392#issuecomment-554723763
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unode @durgaBahadur It looks like `pandoc-placetable` is now getting generated correctly in `pkgs/development/haskell-modules/hackage-packages.nix` thanks to the fix from peti.

However, it is still marked broken.  Could you send a PR marking it unbroken?

Here's a video explaining how to do this:
https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968
