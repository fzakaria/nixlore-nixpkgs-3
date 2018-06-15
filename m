From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 8.4.3 is broken in master
Date: Fri, 15 Jun 2018 07:58:39 +0000
Message-ID: <42033.c397544533@nixpkgs.nixlore.dev>
In-Reply-To: <42033@nixpkgs.nixlore.dev>
References: <42033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42033#issuecomment-397544533
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I restarted the build on Hydra, and it failed again. Then I ran it locally using commit 1511a45ba65e502e210306969f4a001241911, and it succeeded there. Wonderful. :confused: 

Hydra has been acting strange lately (running out of memory, etc.). Maybe these build failures are another side effect of those troubles.
