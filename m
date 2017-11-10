From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Fri, 10 Nov 2017 20:11:53 +0000
Message-ID: <31263.c343574056@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-343574056
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That too won't work, from https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-341882191:

> On `/etc/ld-nix.so.cache` -- this won't actually help because one still needs `LD_LIBRARY_PATH` for things like `/run/opengl-driver`. I tried to add `NIX_LD_LIBRARY_PATH` some time ago but ld.so's codebase is awful and I lost my motivation along the way. I have even mentioned problems with `LD_LIBRARY_PATH` during NixCon but not sure how to tackle that yet.
