From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Sat, 24 Dec 2016 05:11:51 +0000
Message-ID: <16199.c269069644@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-269069644
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off topic: @jgeerds: the easiest way to get anaconda up and running (at least these days) is to run emacs from a nix-shell exposing the required dependencies. This works for me `nix-shell -p python2 python2Packages.setuptools --command emacs`. Seems like anaconda mode uses setuptools not only to install the server, but also to check if it is installed (this has changed over time) so you have to start emacs this way every time.
