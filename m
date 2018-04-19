From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: init at 20070917
Date: Thu, 19 Apr 2018 17:38:31 +0000
Message-ID: <38803.c382820382@nixpkgs.nixlore.dev>
In-Reply-To: <38803@nixpkgs.nixlore.dev>
References: <38803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38803#issuecomment-382820382
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that might be neat and lessen the maintenance burden would be an automatic importer of these Sage packages. It's common to have things like this for instance "cabal2nix" or "emacs2nix". Perhaps someone wants to try something like "spkg2nix".

A good start for the above would be creating a shared file like ```pkgs/science/math/sage/default.nix``` that holds all of the sage stuff. Not sure if that makes sense it just might help with clutter in all-packages.nix at least.
