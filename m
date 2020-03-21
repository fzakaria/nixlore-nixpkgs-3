From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Sat, 21 Mar 2020 12:22:18 +0000
Message-ID: <80355.c602036735@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-602036735
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This objection is silly to me. All of the non-bootstrap GHCs have LLVM (optionally) in `propagatedBuildInputs`. Maybe it's good, maybe it's bad, but it's certainly consistent, and consistency is good. Let's make it consistent and then make it better.
