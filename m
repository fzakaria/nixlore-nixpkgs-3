From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Wed, 23 Jan 2019 13:04:32 +0000
Message-ID: <53433.c456793841@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-456793841
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I tried that and it did work, and I can't figure out how to reproduce this outside a nix build. So I'm a bit stuck. What I do know:

 - GHC 8.4.4 works fine (not sure what version of Cabal)
 - GHC 8.6.3/Cabal 2.4.x seems to break

If someone can give me cabal commands to reproduce this (within a nix environment is fine) I can investigate more.

In the meantime I'll go ahead and release 2.14.2 to at least get MonadFail sorted out.
