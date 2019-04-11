From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: get rid of `--prefix PYTHONPATH`
Date: Thu, 11 Apr 2019 11:07:01 +0000
Message-ID: <22688.c482070527@nixpkgs.nixlore.dev>
In-Reply-To: <22688@nixpkgs.nixlore.dev>
References: <22688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22688#issuecomment-482070527
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused why `$ nix-shell -p gitAndTools.pre-commit --run 'echo $PYTHONPATH'` contains a bunch of stuff, shouldn't `buildPythonApplication` not leak `PYTHONPATH`?

I guess a bit related, but not the same issue :)
