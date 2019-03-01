From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Fri, 01 Mar 2019 23:12:05 +0000
Message-ID: <56493.c468843108@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-468843108
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's a known issue in ghc 8.4.4:

https://ghc.haskell.org/trac/ghc/ticket/15780

I would try ghc 8.4.3 or wait for ghc 8.4.5 to come out.

/cc @bgamari
