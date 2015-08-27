From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Thu, 27 Aug 2015 09:45:03 +0000
Message-ID: <9471.c135366804@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-135366804
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll update the haskell package set to a more stable version soon'ish. Getting rid of _all_ errors is going to be hard, though, because Darwin/x86_64 is living in the wild west Haskell-wise and a _lot_ of builds fail on that platform.
