From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sat, 15 Feb 2014 13:43:14 +0000
Message-ID: <792.c35156453@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-35156453
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as I guess there are better ways to do it, e.g. the PythonFullWithEnvPackages idea from @iElectric.

The idea is to be able to provide a python that can be installed with nix-env and also be able to install (and "activate") modules for this python with nix-env. Just like it works in "standard" linux distros.
