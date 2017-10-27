From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark packages as broken when their dependencies cannot be met (was font-lock-plus missing from emacsPackages)
Date: Fri, 27 Oct 2017 08:24:11 +0000
Message-ID: <30532.c339906752@nixpkgs.nixlore.dev>
In-Reply-To: <30532@nixpkgs.nixlore.dev>
References: <30532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30532#issuecomment-339906752
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But Melpa haven't removed font-lock+ yet since the dependency issues aren't resolved yet. You can see the package on their website: https://melpa.org/#/font-lock%2B

So I find it weird that it would be dropped from NixOS before it's actually gone from Melpa. I agree that Emacs Wiki packages is a bad idea, but they need to resolve their deps before they actually drop things. Which they seem to work on.
