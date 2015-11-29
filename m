From: "waern" <waern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.10.3 (and later) don't compile on NixOS
Date: Sun, 29 Nov 2015 22:21:21 +0000
Message-ID: <10752.c160476168@nixpkgs.nixlore.dev>
In-Reply-To: <10752@nixpkgs.nixlore.dev>
References: <10752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10752#issuecomment-160476168
X-GitHub-Login: waern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me like this is the offending GHC commit: https://github.com/ghc/ghc/commit/296bc70b5ff6c853f2782e9ec5aa47a52110345e

I'll investigate a bit more and try to file a GHC ticket.
