From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Python discussion and Python and Plone development
Date: Sun, 21 Feb 2016 20:25:05 +0000
Message-ID: <13244.c186906940@nixpkgs.nixlore.dev>
In-Reply-To: <13244@nixpkgs.nixlore.dev>
References: <13244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13244#issuecomment-186906940
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks. I was not aware of python-on-nix docs. Would've definitely helped earlier.

@garbas I'd just drop "Plone development" chapter for now, and replace it later with more generic "Buildout" development later.

@garbas, @cillianderoiste What should we do with various zc_buildout versions vs. zc_buildout_nix? Should zc_buildout_nix behavior be made the default? (And maybe an option to turn it off at will.) zc_buildout_nix is patched to always prefer packages from the current nix environment and made possible to e.g. properly build Plone in Nix until namespace packages broke with buildout due to wheels.
