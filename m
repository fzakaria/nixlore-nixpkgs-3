From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Wed, 20 May 2015 16:49:46 +0000
Message-ID: <7823.c103956450@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-103956450
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu Well, the warnings are spurious in this case. The strip command can't strip ocaml code, so it shouldn't be run. The 'dontStrip' solves the root cause of the problem (strip shouldn't be run on ocaml code). However, it would be nice if that was just automatic. I think your suggestion of a small derivation for ocaml is probably the right way to go. I just need to figure that out, I am still a very new to nix.

@vbgl Thanks for the comments. I will get these resolved shortly. I am traveling today and tomorrow so it will probably be friday before I can do anything.
