From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Sat, 10 Aug 2019 14:53:31 +0000
Message-ID: <12141.c520154945@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-520154945
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t remember why I did not report back, but I did move to use zc_buildout_nix-package and contributed that to make it work in my use cases.

That said, I still have an extra patch over it to make bin/-scripts have correct interpreter https://github.com/datakurre/nix-files/blob/master/overlays/custom/plone-env/default.nix#L68
