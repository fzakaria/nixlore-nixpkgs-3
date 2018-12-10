From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Regenerate
Date: Mon, 10 Dec 2018 12:18:59 +0000
Message-ID: <51613.c445796375@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613#issuecomment-445796375
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny FYI I rebased your changes onto master (where `meguca` got fixed and `quassel-webserver` got removed which resolves all merge conflicts btw).

To make the rebase easier, I squashed both regenerations into one commit and confirmed that it works by running `nix-review rev 6d21e8d361157697dfe870f90eddceacecc3e576`. I'll wait for ofBorg to evaluate, then this is mergable IMHO.
