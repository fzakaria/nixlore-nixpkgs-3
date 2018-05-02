From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Wed, 02 May 2018 07:41:45 +0000
Message-ID: <39646.c385891554@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-385891554
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a separate derivation for `Setup.hs` seems like a really bad idea considering that we have 10,000+ Haskell packages in Nixpkgs.
