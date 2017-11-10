From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Fri, 10 Nov 2017 21:22:53 +0000
Message-ID: <31094.c343590418@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343590418
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :-) That's one way to fix it, another one that probably doesn't require patching Autoconf script is by redefining `PYTHON2_LIBDIR` to `$out`. Anyway, this isn't going to get merged until someone finds how to stop `python3.buildEnv` from pulling in `dev` paths.
