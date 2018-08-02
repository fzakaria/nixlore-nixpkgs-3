From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Thu, 02 Aug 2018 18:53:16 +0000
Message-ID: <44354.c410031239@nixpkgs.nixlore.dev>
In-Reply-To: <44354@nixpkgs.nixlore.dev>
References: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354#issuecomment-410031239
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really high! I think we may just have too many packages? Maybe need to remove a few ```recurseIntoAttrs``` uses.
