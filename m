From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: can't compile warp in ghcWithPackages, maybe problem with nats?
Date: Mon, 11 May 2015 21:43:18 +0000
Message-ID: <7240.c101057860@nixpkgs.nixlore.dev>
In-Reply-To: <7240@nixpkgs.nixlore.dev>
References: <7240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7240#issuecomment-101057860
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I think that the problems we've had with 7.10.1 plus parallel building are not worse yet than the ones we've had with 7.8.4 w/o parallel building, so I'm included to wait a little longer before we decide to revert. We might also try to disable parallel building with 7.10.x first, if these kind of issues continue to pop up frequently.
