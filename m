From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.nevergrad: init at 0.3.2
Date: Mon, 30 Mar 2020 13:47:24 +0000
Message-ID: <80424.c606009724@nixpkgs.nixlore.dev>
In-Reply-To: <80424@nixpkgs.nixlore.dev>
References: <80424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80424#issuecomment-606009724
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help.
I tried `nix-build` too but that didn't reproduce the problem either (the tests passed).

I tried to package fcmaes a few days ago and asked for help here : https://discourse.nixos.org/t/build-a-python-package-which-uses-a-c-library/6097/2
It looks like the pre-built lib need to be patched for mkl but I'm not sure how to do that.
Btw, I've just noticed the project seems to include the source code of the lib, so maybe we can build it ourself. I'll try to do that.
