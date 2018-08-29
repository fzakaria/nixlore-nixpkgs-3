From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New jupyter service
Date: Wed, 29 Aug 2018 06:13:50 +0000
Message-ID: <45697.c416836715@nixpkgs.nixlore.dev>
In-Reply-To: <45697@nixpkgs.nixlore.dev>
References: <45697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45697#issuecomment-416836715
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make the ihaskell work with the new service (see https://github.com/gibiansky/IHaskell/issues/920) but it's still impractical since I had to wrap ihaskell etc. We definitely should have packages generate a kernel.json and just load it the jupyter service (eventually using JUPYTER_PATH).
