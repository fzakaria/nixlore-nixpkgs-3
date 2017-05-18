From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilers should be supported better/more available
Date: Thu, 18 May 2017 16:13:04 +0000
Message-ID: <24899.c302457875@nixpkgs.nixlore.dev>
In-Reply-To: <24899@nixpkgs.nixlore.dev>
References: <24899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24899#issuecomment-302457875
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 My greatest problem with the two ways to get crosscompilers in nixos (expression above, AFAICT, is the legacy method) lies within the lack of examples, rather than documentation of the primitives. 

It took me a long while to get the expression above going, and even then I could not make it work alongside the rust compiler. Getting a rust with both host libraries and target libraries into the expression above would strip the host libraries (no matter what I did), breaking them in the process and by extension breaking compilation of libraries that depend on build scripts.

I would gladly try the alternatives, but I do not want to spend hours fiddling with nix either.
