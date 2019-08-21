From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Wed, 21 Aug 2019 21:28:37 +0000
Message-ID: <65813.c523656621@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-523656621
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks for your comment. 

If I'm not mistaken, to apply your proposed solution to the package that I am writing, I would need to invoke `wrapCCWith`/`wrapCC` on the package, and then override the result of that? I think this would be the only way to get a value for `targetPrefix`?

I'm not sure if that would be a better solution to my problem than what I've submitted in this PR. If my description of the motivation was unclear, you can see the package I am writing [here](https://github.com/davidtwco/nixfiles/blob/fe05d146db03b3f22d85a9b494cf3cb4ebf694e8/overlay.nix#L74-L87) and [here](https://github.com/davidtwco/nixfiles/blob/master/packages/computecpp.nix).
