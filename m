From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: why i need cplex when install haskell.packages.ghc844?
Date: Fri, 02 Nov 2018 02:36:17 +0000
Message-ID: <49388.c435252579@nixpkgs.nixlore.dev>
In-Reply-To: <49388@nixpkgs.nixlore.dev>
References: <49388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49388#issuecomment-435252579
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you perhaps mean `haskell.compiler.ghc844`? `haskell.packages.ghc844` refers to the whole package set for that version of the compiler AFAICT.
