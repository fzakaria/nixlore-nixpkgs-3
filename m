From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to query emacs packages on either melpaPackages and melpaStablePackages
Date: Sun, 01 Apr 2018 03:55:06 +0000
Message-ID: <38162.c377741873@nixpkgs.nixlore.dev>
In-Reply-To: <38162@nixpkgs.nixlore.dev>
References: <38162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38162#issuecomment-377741873
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running ```nix-env -f "<nixpkgs>" -qaP -A emacsPackagesNg``` should hopefully still work. ```ess-R-object-popup``` has been removed from MELPA and that must have broken it.
