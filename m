From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library system-fileio tests fail
Date: Wed, 04 Feb 2015 17:08:11 +0000
Message-ID: <6144.c72894727@nixpkgs.nixlore.dev>
In-Reply-To: <6144@nixpkgs.nixlore.dev>
References: <6144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6144#issuecomment-72894727
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't. My nix-fu is weak, but it appears to be a nix packaging issue?

Or is the policy to try to convince library authors to ensure that all of their extra files are properly caught by cabal2nix?

A similar problem was occuring with `shake` a little while back, but I haven't tested it recently.
