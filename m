From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Fri, 02 Feb 2018 08:30:09 +0000
Message-ID: <34387.c362519319@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362519319
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... build parallelism bug such that hydra builders end up building documentation but you don't?? Haha :P.

As a sanity check-- always nice to have a bit of sanity-- can you quickly try and confirm that the dummy document I posted above fails to build in nix-shell for sage? Just want to be sure it's not, somehow, a leaky sandbox situation or something. :)
