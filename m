From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-cabal-bounds: New expression
Date: Thu, 01 May 2014 12:59:30 +0000
Message-ID: <2311.c41907654@nixpkgs.nixlore.dev>
In-Reply-To: <2311@nixpkgs.nixlore.dev>
References: <2311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2311#issuecomment-41907654
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I found out why versionAtLeast didn't work. The argument order for versionAtLeast is opposite ... how confusing.
