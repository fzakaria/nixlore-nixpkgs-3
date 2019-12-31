From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/haskell: Added quickjump option to the haskell mkDerivation
Date: Tue, 31 Dec 2019 00:48:51 +0000
Message-ID: <75942.c569838586@nixpkgs.nixlore.dev>
In-Reply-To: <75942@nixpkgs.nixlore.dev>
References: <75942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75942#issuecomment-569838586
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mgttlinger Could you instead add the condition on the `doHaddockQuickJump` function argument?

That will make it easier for people to override (in case they are doing something tricky like using a recent version of haddock with an older compiler).  It is also similar to how a lot of the other arguments work.

Once you make this change, I will test it out.
