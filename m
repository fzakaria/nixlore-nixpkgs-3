From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficult to override the `Cabal` version used for setup.hs
Date: Fri, 07 Sep 2018 14:44:27 +0000
Message-ID: <46166.c419462061@nixpkgs.nixlore.dev>
In-Reply-To: <46166@nixpkgs.nixlore.dev>
References: <46166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46166#issuecomment-419462061
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true. There's just the slight sanity check of not getting both the built-in and custom Cabal with that approach. I vaguely recall having some issues with that in the past.
