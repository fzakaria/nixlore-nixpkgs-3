From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Wrapper causes symlinks to be created all over the place
Date: Sat, 12 Aug 2017 11:28:02 +0000
Message-ID: <27866.c321975397@nixpkgs.nixlore.dev>
In-Reply-To: <27866@nixpkgs.nixlore.dev>
References: <27866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27866#issuecomment-321975397
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module rewrites the git hooks using sed on every start https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-255535192.

@valeriangalliat wrote that part of the package, see here https://github.com/NixOS/nixpkgs/pull/13566.

I don't have the time to work at the package, sorry. `STATIC_ROOT_PATH` is probably the way to go.
