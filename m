From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLocalCabal: allow drvArgs in buildLocalCabalWithArgs
Date: Mon, 05 May 2014 20:48:16 +0000
Message-ID: <2529.c42237421@nixpkgs.nixlore.dev>
In-Reply-To: <2529@nixpkgs.nixlore.dev>
References: <2529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2529#issuecomment-42237421
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm so `drvArgs` is maybe not the best name, since that's the name for arguments passed to the primitive `derivation` function. Can you name this something that indicates that it's arguments that will be passed to `cabal.mkDerivation`?
