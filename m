From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Sat, 23 Nov 2019 22:28:08 +0000
Message-ID: <73957.c557838570@nixpkgs.nixlore.dev>
In-Reply-To: <73957@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#issuecomment-557838570
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your contribution!

Emacs packages should go in the emacs package set, this one should go in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/manual-packages.nix.

This is not only an organisational thing but also so that functions like `emacsWithPackages` can pick it up.
