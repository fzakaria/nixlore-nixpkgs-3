From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hakyll: remove outdated patch.
Date: Thu, 19 Sep 2019 12:58:37 +0000
Message-ID: <69095.c533118994@nixpkgs.nixlore.dev>
In-Reply-To: <69095@nixpkgs.nixlore.dev>
References: <69095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69095#issuecomment-533118994
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen Could you remove `hakyll` from the list of known broken packages?

See this explanation on how to to this:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968

I've confirmed that `hakyll` builds, so once you do this we can get this PR merged in.
