From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Fri, 24 Oct 2014 15:51:09 +0000
Message-ID: <2689.c60406832@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60406832
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pinged @edolstra on IRC earlier and apparently the Darwin Hydra box is currently dead (unreachable) and he will not be around there physically until Tuesday so even if we had SSH access, we can't do any testing until it's back to life.

Also `<niksnut> well, there is nothing very specific about that machine, it's just 10.9 with little else installed`

But thank you for posting that @puffnfresh ; if you can just run --version on resulting Haddock binary to make sure it's not somehow `showVersion` screwing up (highly doubt) then that'd be great. Also please post the `.h` file next to that so we can compare with Hydra's if we do get access there eventually.
