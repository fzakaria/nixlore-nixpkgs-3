From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-ffi: init at git 2014-11-03
Date: Thu, 12 Nov 2015 14:46:04 +0000
Message-ID: <10984.c156122576@nixpkgs.nixlore.dev>
In-Reply-To: <10984@nixpkgs.nixlore.dev>
References: <10984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10984#issuecomment-156122576
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please rewrite this for emacsPackagesNg using melpaBuild in
top-level/emacs-packages.nix? I'd run `make` in `preBuild` and the rest
should be handled by melpaBuild.
