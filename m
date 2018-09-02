From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 11:13:15 +0000
Message-ID: <45935.c417922972@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-417922972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I still cannot reproduce. Could you share your `configuration.nix`?

P.S. `nix-env -iA` is much faster (without `-A` it needs to go through the whole nixpkgs and check `name` attributes of packages, instead of just traversing attribute path)
