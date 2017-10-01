From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoinarmory: build correctly from source, using *our* libs
Date: Sun, 01 Oct 2017 21:44:11 +0000
Message-ID: <29977.c333409143@nixpkgs.nixlore.dev>
In-Reply-To: <29977@nixpkgs.nixlore.dev>
References: <29977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29977#issuecomment-333409143
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak, I left it out purposefully, not to bloat the patch even more, to keep it minimal. Thank you for the kind words! :blush:

@jb55, I… d-don’t think so, given the specifics of that community, but if you want to try… :disappointed:  \*But\*! Notice, that this patch is mostly changing `include "something.h"` to a correct `include <cryptopp/something.h>` — I wouldn’t expect those fragments to change very often. If you look into git-blame of upstream, they indeed don’t. :blush:
