From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: 4.8.2 -> 4.9.3
Date: Sat, 11 Apr 2020 10:55:29 +0000
Message-ID: <84822.c612392765@nixpkgs.nixlore.dev>
In-Reply-To: <84822@nixpkgs.nixlore.dev>
References: <84822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84822#issuecomment-612392765
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the off-by-one error in the original patch and added it to nixpkgs - this seemed preferrable over bumping to a WIP snapshot, or keeping subsurface broken till a release is done.

I know patches in nixpkgs are usually discouraged, but this one is really small, fixed in upstreams master in a nontrivial backportable fashion, and more understandable than something like [this](https://git.archlinux.org/svntogit/community.git/commit/trunk?h=packages/subsurface&id=e9c978cd8b0f2a5feef94ae6038ded4e0812e83e).

PTAL.
