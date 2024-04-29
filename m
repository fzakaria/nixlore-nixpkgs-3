From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Mon, 29 Apr 2024 07:55:04 +0000
Message-ID: <30336.c2082093081@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-2082093081
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's why I mentioned it is "currently available (updated) **only** as a SNAP package". The previous DEB and RPM packages on which the NixOS [skypeforlinux](https://search.nixos.org/packages?channel=unstable&show=skypeforlinux&from=0&size=50&sort=relevance&type=packages&query=skype) package is built are no longer maintained/updated. I tried it and it works with @io12's [nix-snap](https://github.com/io12/nix-snapd). Thank you for that! But not that good unfortunately, menus/options get stuck and lag greatly. Not sure if it is due to nix-snap implementation or the skype snap package itself. The web version of Skype works much better by the way.
