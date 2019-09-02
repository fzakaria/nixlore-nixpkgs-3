From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 02 Sep 2019 06:34:42 +0000
Message-ID: <66277.c527020654@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-527020654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[8.4.4 has been succeeding](https://hydra.nixos.org/job/nixpkgs/trunk/haskell.compiler.ghc844.aarch64-linux) (except for occasional time-outs)... so any arguments against defaulting aarch64 to that version?  For now at least, but I can't see this moving forward so it might well remain that way for 19.09.
