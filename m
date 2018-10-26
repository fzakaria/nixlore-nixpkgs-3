From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: introduce --no-merge-sources
Date: Fri, 26 Oct 2018 23:19:16 +0000
Message-ID: <48274.c433567662@nixpkgs.nixlore.dev>
In-Reply-To: <48274@nixpkgs.nixlore.dev>
References: <48274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48274#issuecomment-433567662
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:man_facepalming: 

Now I'm just running into problems with not being able to find `./include.sh` even though its hash-bang is `/usr/bin/env bash`. I can even completely run the build inside a shell, but nix-build just doesn't want to work.
