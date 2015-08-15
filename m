From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages lose theire "overrideScope" attribute after a normal "override"
Date: Sat, 15 Aug 2015 21:13:19 +0000
Message-ID: <7953.c131448612@nixpkgs.nixlore.dev>
In-Reply-To: <7953@nixpkgs.nixlore.dev>
References: <7953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7953#issuecomment-131448612
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work, so I guess a better question is: How do I do that?  I have a `default.nix` in a directory, and I want to "nix-build" in that directory, with profiling enabled for that build.
