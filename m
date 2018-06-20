From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: Limit usage of --extra-framework-dirs on Darwin for compat
Date: Wed, 20 Jun 2018 02:29:20 +0000
Message-ID: <41084.c398604499@nixpkgs.nixlore.dev>
In-Reply-To: <41084@nixpkgs.nixlore.dev>
References: <41084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41084#issuecomment-398604499
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Yes the condition is weird AF. I was gonna make it unconditional with the understanding that it would have no effect on Linux anyways. But then it failed with the Canal that came with GHC 8 on Darwin for unknown reasons. I think that was Cabal 1.24 and I tried the flag on Linux and it was recognized! So I have no idea what's going on.
