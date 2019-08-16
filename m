From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Fri, 16 Aug 2019 19:57:44 +0000
Message-ID: <66725.c522132910@nixpkgs.nixlore.dev>
In-Reply-To: <66725@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#issuecomment-522132910
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could probably backport something less intrusive if we really have to.
> But I'd rather see the proper fix to go into staging ;-)

Yeah that seems reasonable. My main concern is changing setup.sh means we have to rebuild everything, which can take up to a week, while just changing qt5-stuff is much quicker. On the other hand, it usually turns out that staging rebuilds everything anyway.
