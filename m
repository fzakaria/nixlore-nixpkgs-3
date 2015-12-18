From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell install doesn't work
Date: Fri, 18 Dec 2015 13:58:03 +0000
Message-ID: <11810.c165783982@nixpkgs.nixlore.dev>
In-Reply-To: <11810@nixpkgs.nixlore.dev>
References: <11810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11810#issuecomment-165783982
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ihaskell install only needs to store a file in some directory. 

I would expect to be able to just use the nix haskell kernel with a non-Nix Jupyter. 

> Op 18 dec. 2015 om 14:48 heeft Peter Simons notifications@github.com het volgende geschreven:
> 
> The very first lines refer to /usr/local/bin/jupyter, which is hardly a package installed by Nix. Apparently, you're trying to mix Nix packages with ones from the host system, and that cannot be expected to work.
> 
> —
> Reply to this email directly or view it on GitHub.
