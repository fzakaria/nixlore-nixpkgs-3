From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 10:12:50 +0000
Message-ID: <27312.c314718122@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314718122
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth did you edit that description or did I misread it the first time? I thought you were always rebasing "your" nixpkgs branch but it doesn't look like it.

The setup you are describing sounds like either 2(i) if upstream are merging your feature branches with history or like 2(ii) if upstream are merging without the history (rebase/squash/etc). How does that play out in practice? (Later, when you merge with a stable upstream that includes the features that you contributed, does Git know that it is the same code or do you get conflicts?)
