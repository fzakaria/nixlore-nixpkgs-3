From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem Installing GHC on Raspberry Pi 3
Date: Thu, 16 Nov 2017 06:12:05 +0000
Message-ID: <31666.c344826183@nixpkgs.nixlore.dev>
In-Reply-To: <31666@nixpkgs.nixlore.dev>
References: <31666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31666#issuecomment-344826183
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalhauge Yes, sorry. In my overlays tree, those files are in a `pkgs/haskell` subdirectory, but I was trying to make it a bit more generic and forgot that Nix would try to load all the `.nix` files in the overlays directory. Sorry about that.
