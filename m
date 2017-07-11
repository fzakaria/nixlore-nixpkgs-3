From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix unusable from within a nix-shell
Date: Tue, 11 Jul 2017 10:24:05 +0000
Message-ID: <25717.c314401776@nixpkgs.nixlore.dev>
In-Reply-To: <25717@nixpkgs.nixlore.dev>
References: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717#issuecomment-314401776
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not true for developers without NixOS at least by default.

People who install Nix and the `nix-daemon` on a non-NixOS host system ought to make sure that their user shells are  configured correctly, IMHO, i.e. by means of `/etc/profile` or other, similar mechanisms. I don't believe that configuring `nix-shell`is the responsibility of cabal2nix, nor do I believe that cabal2nix should jump through hoops to function in an incorrectly configured environment.
