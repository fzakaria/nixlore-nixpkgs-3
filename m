From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: fix linking by the IDE;
Date: Wed, 27 May 2020 00:10:32 +0000
Message-ID: <88839.c634345831@nixpkgs.nixlore.dev>
In-Reply-To: <88839@nixpkgs.nixlore.dev>
References: <88839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88839#issuecomment-634345831
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, current `stdenv` only adds `$out` directories to rpath things, but I guess one could in principle manually add some more `-rpath` entries by overriding `NIX_LDFLAGS`. Which might or might not need propagation. so let's wait and see.
