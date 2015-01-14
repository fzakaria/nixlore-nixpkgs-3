From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages: Should `env` provide `cabal-install`?
Date: Wed, 14 Jan 2015 10:38:17 +0000
Message-ID: <5764.c69897917@nixpkgs.nixlore.dev>
In-Reply-To: <5764@nixpkgs.nixlore.dev>
References: <5764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5764#issuecomment-69897917
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, nice timing! Using a non-pure enivorment could work, but I've had problems in the past with other Haskell executables I use interfering with my build env. However, now that we're not relying on the wrapper - maybe all those problems are solved?
