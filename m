From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-gi Haskell package fails to build
Date: Mon, 30 Apr 2018 10:50:32 +0000
Message-ID: <37724.c385365386@nixpkgs.nixlore.dev>
In-Reply-To: <37724@nixpkgs.nixlore.dev>
References: <37724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37724#issuecomment-385365386
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, but I don't know what these errors mean. This is some issue specific to haskell-gi, and I don't know anything about that package. I do know that it needs all kinds of special paths and environment variables set up (https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L54-L61), but I don't really know what that stuff is good for any why it is required.
