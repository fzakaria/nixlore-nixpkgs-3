From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Sun, 27 Sep 2015 15:21:23 +0000
Message-ID: <10043.c143567266@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143567266
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you've lost the `for` cycle when patching deps in `elpy`. Copy-paste is not good.

You mean that, during the patchPhase, I could map substitution on elpy.el and elpy-pkg.el instead of copy/paste. Indeed. 
Thanks @oxij.

(I reformulated because I did not get it at first.)
