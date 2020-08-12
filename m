From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pip in virtual env when using venv module from python3.withPackages
Date: Wed, 12 Aug 2020 19:18:56 +0000
Message-ID: <79702.c673061496@nixpkgs.nixlore.dev>
In-Reply-To: <79702@nixpkgs.nixlore.dev>
References: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-673061496
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checking in after some inactivity. 

The issue is still present to date, my current workaround is to use `nix-shell -p python3 --command 'python -m venv venv'` to create a virtual environment in the `venv` directory. 

I am not too bothered about that, but my use case of having a Python environment in my profile **and** being able to create virtual envs is that I both need to write quick and dirty scripts with a bunch of non standard library and do project development with virtual envs (hope this makes sense!)

Thanks again work working on NixOS!
