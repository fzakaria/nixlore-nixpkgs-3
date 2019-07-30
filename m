From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Tue, 30 Jul 2019 20:52:21 +0000
Message-ID: <59189.c516591041@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-516591041
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My errors were simply a side effect of running the generation on an unstable internet connection.
I re-ran the generation and building my emacs config with 74 packages works great :) 

@bendlas How do you feel about merging me merging this (providing ofborg gives thumbs up)?

I think we just want to copy the name mappings from emacs2nix https://github.com/ttuegel/emacs2nix/blob/9143b374be02bd6220fd6317f1b72837ce8254bf/names.nix before we do the merge.

cc'ing a few other known emacs users for testing
@matthewbauer @ttuegel @etu @talyz @tazjin
