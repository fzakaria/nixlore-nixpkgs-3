From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Thu, 20 Aug 2015 15:39:00 +0000
Message-ID: <8129.c133054806@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-133054806
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was this bug closed? Shouldn't we at least disable haddock for older ghc versions on darwin in this case? Just letting the builds fail doesn't sound like a good solution to me.
