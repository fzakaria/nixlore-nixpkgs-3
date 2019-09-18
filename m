From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC can no longer any link executables
Date: Wed, 18 Sep 2019 15:37:10 +0000
Message-ID: <69023.c532741742@nixpkgs.nixlore.dev>
In-Reply-To: <69023@nixpkgs.nixlore.dev>
References: <69023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69023#issuecomment-532741742
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably is GHC bug though. Things like gmp and libiconv get their paths hardcoded so this isn't a problem. I would expect the same treatment for elfutils. https://gitlab.haskell.org/ghc/ghc/wikis/dwarf/status should provide a ```--with-dwarf-libraries``` arg.
