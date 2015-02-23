From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes and patches for a lot of packages for GHC 7.10
Date: Mon, 23 Feb 2015 10:56:13 +0000
Message-ID: <6526.c75522567@nixpkgs.nixlore.dev>
In-Reply-To: <6526@nixpkgs.nixlore.dev>
References: <6526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6526#issuecomment-75522567
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it's a good idea to put a fix such as the one for `fetchpatch` into a separate commit (preferably with some explanation in the commit message about the problem that existed prior to the change). As it is now, people who wonder about that change will use "git blame" to find a commit that says "fix ghc 7.10.1", and that seems a wee bit misleading. Just my 2 cents.
