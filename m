From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris doesn't have Builtins or Prelude packages available
Date: Sat, 19 May 2018 06:12:14 +0000
Message-ID: <33994.c390382829@nixpkgs.nixlore.dev>
In-Reply-To: <33994@nixpkgs.nixlore.dev>
References: <33994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33994#issuecomment-390382829
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's interesting... so `idris` is now a top-level package? Yeah If just install `idris` instead of `haskellPackages.idris` everything works fine. I don't know if it's a priority to make `haskellPackages.idris` actually work, but just installing `idris` is fine for me, so I'm willing to close this issue if this is a known way of how `haskellPackages` is supposed to work.
