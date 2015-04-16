From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix lambdabot and related packages
Date: Thu, 16 Apr 2015 10:46:09 +0000
Message-ID: <7414.c93705903@nixpkgs.nixlore.dev>
In-Reply-To: <7414@nixpkgs.nixlore.dev>
References: <7414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7414#issuecomment-93705903
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, I've seen it -- it uses old `Haskell` architecture -- consider this a port to `haskell-ng` with fixes for GHC 7.8 and NixOS service (and goodies like specification of needed lambdabot modules).
