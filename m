From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cabal2nix` build fails on clean install
Date: Sat, 11 Aug 2018 23:38:46 +0000
Message-ID: <44915.c412308385@nixpkgs.nixlore.dev>
In-Reply-To: <44915@nixpkgs.nixlore.dev>
References: <44915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44915#issuecomment-412308385
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now that I do a bit more searching first, I find that this was fixed over in https://github.com/NixOS/cabal2nix/issues/369 by commit https://github.com/NixOS/nixpkgs/commit/94815133604a0ff3b8831a6322c3b0138c2f0d96.
