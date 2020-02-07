From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Fri, 07 Feb 2020 01:27:23 +0000
Message-ID: <79155.r354883045@nixpkgs.nixlore.dev>
In-Reply-To: <79155@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#pullrequestreview-354883045
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you try to get upstream to release this to hackage?

If they do so, then this will be automatically available in nixpkgs and we will hopefully not have to do any work to keep it updated.

--------------------

If upstream doesn't want to upload to hackage, then there are a couple things that should be changed here.

The biggest thing is that this file should be generated automatically with `cabal2nix`.  Take a look at how `spago` is packaged, and try to replicate that.
