From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken dependency(ies) in haskell warp
Date: Mon, 11 May 2015 21:19:13 +0000
Message-ID: <7812.c101050513@nixpkgs.nixlore.dev>
In-Reply-To: <7812@nixpkgs.nixlore.dev>
References: <7812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7812#issuecomment-101050513
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a `ghcWithPackages` environment that contains `warp` will run `ghc-pkg check`. Building `warp` does not do that, so the errors isn't detected.
