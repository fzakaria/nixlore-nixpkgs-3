From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs-packages: various updates
Date: Tue, 17 May 2016 14:14:18 +0000
Message-ID: <15517.c219730562@nixpkgs.nixlore.dev>
In-Reply-To: <15517@nixpkgs.nixlore.dev>
References: <15517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15517#issuecomment-219730562
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we really need to figure out how to not change the recipe information if it didn't change

Yes, it inflates the diff sizes. I've opened ttuegel/emacs2nix#26 on that front.

There is also the issue that the spurious changes make it difficult to see the real changes. Related issues are ttuegel/emacs2nix#8 and ttuegel/emacs2nix#25.
