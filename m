From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanup all-packages.nix
Date: Mon, 07 May 2018 16:37:11 +0000
Message-ID: <40047.c387124740@nixpkgs.nixlore.dev>
In-Reply-To: <40047@nixpkgs.nixlore.dev>
References: <40047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40047#issuecomment-387124740
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple questions:

1) Did you check that all removed Emacs packages are bit-by-bit equal (where it matters) to the ones in `emacsPackagesNg` or did you test the ones from `emacsPackagesNg`?

I'm asking because non-Ng `emacsPackages` still exist exactly because many packages from MELPA need some fixes/substitutions to work properly and non-Ng versions do those things, while `Ng` don't.

2) What are your thoughts on autogenerating `all-packages.nix`?
