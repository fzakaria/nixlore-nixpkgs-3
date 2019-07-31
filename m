From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Wed, 31 Jul 2019 10:17:28 +0000
Message-ID: <59189.r268915279@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189#pullrequestreview-268915279
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've just tried to run `./update-melpa`, it took a while but the result seemed fine. And I can build packages: `nix-build -A emacsPackagesNg.magit`

Reviewed-by: etu <etu@users.noreply.github.com>
