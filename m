From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Sun, 12 Jun 2016 21:54:28 +0000
Message-ID: <16199.c225462810@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-225462810
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From glancing at the package, it looks like it comes with its own python script, that just imports its dependecies from `PYTHONPATH`.
It could live in `pkgs/applications/editors/emacs/emacs-modes/webkit/default.nix` and be defined by [buildPythonPackage](https://nixos.org/nixpkgs/manual/#ssec-build-python-package), right?
