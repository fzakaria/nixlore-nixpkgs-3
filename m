From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Sat, 08 Jun 2019 06:56:17 +0000
Message-ID: <59189.c500101804@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-500101804
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to use extracted libraries and to handle melpa-stable. I think the melpa part should be mostly ready, now. Please give it a whirl.

Does anybody care about some changed package names? e.g. `_0blayout` now needs to be referenced as `emacsPackages."0blayout"`. I think this is justified, because there might be more renames, that the old scheme might not have caught either, e.g. `@`, and I don't feel like reverse engineering it all, given that the user benefit would be dubious at best ..
