From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell install doesn't work
Date: Fri, 18 Dec 2015 13:48:23 +0000
Message-ID: <11810.c165782333@nixpkgs.nixlore.dev>
In-Reply-To: <11810@nixpkgs.nixlore.dev>
References: <11810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11810#issuecomment-165782333
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The very first lines refer to `/usr/local/bin/jupyter`, which is hardly a package installed by Nix. Apparently, you're trying to mix Nix packages with ones from the host system, and that cannot be expected to work.
