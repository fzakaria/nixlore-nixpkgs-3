From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Wed, 11 Sep 2019 22:32:44 +0000
Message-ID: <67934.c530591804@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-530591804
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to figure out the issue with vendoring ``ducc``, but I haven't made any progress.

I tried generating a nix derivation using ``carnix``, but it also failed on ``ducc``, this time with:
``Could not translate target``.

I'm assuming the issue is related to the dependency using a git repo rather than crates.io, but it's not clear how it should be fixed.
