From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary caches for Haskell packages with profiling enabled?
Date: Wed, 30 Sep 2015 07:58:31 +0000
Message-ID: <10143.c144318436@nixpkgs.nixlore.dev>
In-Reply-To: <10143@nixpkgs.nixlore.dev>
References: <10143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10143#issuecomment-144318436
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't provide any profiled versions of the Haskell package set (neither on `hydra.nixos.org` nor on `hydra.cryp.to`). It's trivial to enable those kind of builds, obviously, but I'm not sure that our infrastructure can take another 7,000 builds. One factor is that our machines aren't necessarily powerful enough to build them. The second, probably even more important factor, is that we don't have enough disk space to store them, i.e. `hydra.nixos.org` is frequently running out of disk space as it is now already.
