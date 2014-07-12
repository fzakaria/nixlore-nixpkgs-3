From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] my-env: Support for running command directly by load-env-xxx script
Date: Sat, 12 Jul 2014 23:13:54 +0000
Message-ID: <3254.c48826651@nixpkgs.nixlore.dev>
In-Reply-To: <3254@nixpkgs.nixlore.dev>
References: <3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3254#issuecomment-48826651
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the use of load-env-xxx now that we have nix-shell? Should we deprecate myEnvFun/load-env-xxx?

Hm, I'm quite new nixos user, so didn't realized that myEnvFun was there before nix-shell created. Currently I have a use case that doesn't covered by nix-shell, still it's probably a useful ML discussion. Anyway I don't think it should block applying this simple change.

> Btw, don't leave out of the commit message the useful comments you have in the PR message! :-)

Will try in future. Or should I ammend a commit?
