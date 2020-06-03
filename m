From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs elpy package with python dependencies
Date: Wed, 03 Jun 2020 06:42:06 +0000
Message-ID: <61885.c637991054@nixpkgs.nixlore.dev>
In-Reply-To: <61885@nixpkgs.nixlore.dev>
References: <61885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61885#issuecomment-637991054
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc: @ardumont you opened an issue earlier somewhat about this #10072

I'm still using elpy (installed from nix) but don't install its dependencies you mention from nix.
Instead, I'm connecting to the venv `M-x pyvenv `venv-name``.
I install the deps per venv through pip (as intended by elpy afaiui).
It's working enough that way.

Cheers,
