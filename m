From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Fri, 15 May 2015 23:30:55 +0000
Message-ID: <7792.c102547005@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-102547005
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh, recommending that our users [switch back to GHC 7.8.4](https://twitter.com/puffnfresh/status/597474734922551296) seems a bit premature. I don't think it's fair to say that the non-determinism bug has gotten worse in 7.10.x based on the evidence we have so far. GHC 7.10.x clearly didn't eliminate the problem -- as we had hoped --, but that's not the same thing as saying that it got worse.
