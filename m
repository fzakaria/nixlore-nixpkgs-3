From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtiff: failed to install libtiff. nix cannot download tiff_4.0.7-6.debian.tar.xz from any mirror.
Date: Tue, 06 Jun 2017 18:53:43 +0000
Message-ID: <26415.c306582771@nixpkgs.nixlore.dev>
In-Reply-To: <26415@nixpkgs.nixlore.dev>
References: <26415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26415#issuecomment-306582771
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, URL is dead. This won't affect most users because it's available through binary caches (so only those not using binary caches, e.g. due to using a different store path), but it would probably be sensible not to rely on debian's package repositories for packages that may just change or disappear beneath our feet. This is a similar issue in nature to #25702 and it would be nice to avoid these…
