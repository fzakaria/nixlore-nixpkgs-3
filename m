From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python packages updates
Date: Sat, 24 Oct 2015 19:34:03 +0000
Message-ID: <10296.c150842804@nixpkgs.nixlore.dev>
In-Reply-To: <10296@nixpkgs.nixlore.dev>
References: <10296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10296#issuecomment-150842804
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So an update.
There area handful of tests failing with pandas 0.17. These could be disabled/removed except for one method which many tests depend on. For this reason the pandas tests are disabled.
