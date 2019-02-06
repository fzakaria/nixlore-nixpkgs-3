From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: editable installation mode for multiple packages
Date: Wed, 06 Feb 2019 08:23:37 +0000
Message-ID: <11957.c460937834@nixpkgs.nixlore.dev>
In-Reply-To: <11957@nixpkgs.nixlore.dev>
References: <11957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11957#issuecomment-460937834
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to be adept of develop mode on ubuntu. I overrode the shellHook of a python package (a few months ago) and just now realized it removed the develop mode.
Shouldn't we add a trace/warning when shellHook is overriden here:
 pkgs/development/interpreters/python/build-python-package-setuptools.nix
or is there a legitimate usecase for it ?
