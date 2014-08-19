From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages and terminfo issues
Date: Tue, 19 Aug 2014 18:48:20 +0000
Message-ID: <3682.c52680721@nixpkgs.nixlore.dev>
In-Reply-To: <3682@nixpkgs.nixlore.dev>
References: <3682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3682#issuecomment-52680721
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt to remedy this issue in https://github.com/peti/nixpkgs/commit/c7d3452da969a344135ca561e84cd70f5739ad70, but unfortunately the patch doesn't apply cleanly because there are other changes to `ghc.mk` that need to be pulled in, too.
