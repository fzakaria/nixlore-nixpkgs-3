From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 13:34:59 +0000
Message-ID: <15216.c216866623@nixpkgs.nixlore.dev>
In-Reply-To: <15216@nixpkgs.nixlore.dev>
References: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216#issuecomment-216866623
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related (newbie) question is how to ADD additional runtime dependencies manually.  It should probably include `git` and `pkg-config` as runtime dependencies, because `stack` will try to shell out to these.

Everything else stack does, it manages itself.  (I.e. downloading and installing Haskell packages, not via Nix.)
