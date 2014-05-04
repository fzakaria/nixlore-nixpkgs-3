From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's glib library does not build on Darwin
Date: Sun, 04 May 2014 19:37:47 +0000
Message-ID: <2486.c42142373@nixpkgs.nixlore.dev>
In-Reply-To: <2486@nixpkgs.nixlore.dev>
References: <2486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2486#issuecomment-42142373
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After waiting 12 hours for everything to rebuild, the resulting GHC panics trying to build lens, so I'm worse off.  I guess I just can't build threadscope with a Nix-built GHC right now.  I'll have to use hsenv and cordon off a special build.
