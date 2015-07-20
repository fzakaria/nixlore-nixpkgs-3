From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: doJailbreak pulls in GHC 7.8.x
Date: Mon, 20 Jul 2015 14:31:25 +0000
Message-ID: <8901.c122903249@nixpkgs.nixlore.dev>
In-Reply-To: <8901@nixpkgs.nixlore.dev>
References: <8901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8901#issuecomment-122903249
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the 7.8.x-built version of `jailbreak-cabal` in the 7.10.x package set was a workaround for https://github.com/peti/jailbreak-cabal/issues/9. I believe the issues we've had have been fixed with the latest Cabal release, so maybe we can get rid of that dependency now.
