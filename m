From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Sun, 26 Oct 2014 12:51:58 +0000
Message-ID: <4666.c60516395@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60516395
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe instead of patching `cabal-install`, we could just print a warning in the `postFixup` phase of cabal-install that explains how to use it? So users should notice that when they install cabal-install and know how to use it?
