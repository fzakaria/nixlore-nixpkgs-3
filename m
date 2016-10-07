From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Fri, 07 Oct 2016 18:17:59 +0000
Message-ID: <17372.c252323990@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-252323990
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seems like these was shaken out in Hydra in the weeks following the first report of this issue? I had this issue with a few accounts after upgrade and just did `/path/to/working/nix-channel --update` and `/path/to/working/nix-env -u --leq` in each of them, and that made everything work again.
