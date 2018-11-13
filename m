From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-opencv: fix build and #47595
Date: Tue, 13 Nov 2018 07:22:19 +0000
Message-ID: <50192.c438162959@nixpkgs.nixlore.dev>
In-Reply-To: <50192@nixpkgs.nixlore.dev>
References: <50192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50192#issuecomment-438162959
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On hackage the `--with-ld=c++` is still in the `Setup.hs` file.

if you want to wait, until that gets updated on hackage and the patch is unnecessary, I can change my pull request to just strip the configure flags cabal2nix generates.

If you want to update cabal2nix to not generate those configure flags in this case any more and wait
for that, I can close the pull request.

So, what shall it be?
