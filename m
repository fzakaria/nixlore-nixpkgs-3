From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook service
Date: Thu, 02 Feb 2017 11:08:45 +0000
Message-ID: <10713.c276929473@nixpkgs.nixlore.dev>
In-Reply-To: <10713@nixpkgs.nixlore.dev>
References: <10713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10713#issuecomment-276929473
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh I'd like to revive this. For comparison I'll paste my dask-worker code that I use privately. The idea (which works fairly well for me) is to provide a python env for each notebook server. E.g. we'd use it like:

We would need one simple env which provides the notebook server, and then one env per kernel, and these can be Python env's but also Haskell, or whatever.

@teh can you share your `services.jupyter` ?
