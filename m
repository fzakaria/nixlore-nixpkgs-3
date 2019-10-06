From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs lsp-mode: 20190926 -> 20191004
Date: Sun, 06 Oct 2019 10:05:58 +0000
Message-ID: <70409.c538730501@nixpkgs.nixlore.dev>
In-Reply-To: <70409@nixpkgs.nixlore.dev>
References: <70409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70409#issuecomment-538730501
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I appreciate the PR we usually (ever?) don't bump emacs packages one-by-one.

We have various auto-update scripts for the various emacs package sources in `pkgs/applications/editors/emacs-modes`, I recommend that you use `update-from-overlay` that will pull from https://github.com/nix-community/emacs-overlay and shouldn't take more than a minute to run.
