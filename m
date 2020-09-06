From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sun, 06 Sep 2020 13:24:52 +0000
Message-ID: <86699.c687788935@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-687788935
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main problem here is, that there is no way to make a change to a Haskell package in nixpkgs without the "extra-knowledge" you are talking about.
Scripts as documentation are a bad solution for a problem that is not solvable without understanding at least parts of it.
So I think the real issue here is documentation, not ease of use.

That being said I personally am not opposed to having an update script in nixpkgs. Maybe a very small wrapper script that just pulls cabal2nix and refers to a regenerate script in there might be a good compromise @peti ?
