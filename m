From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix build of ghcjs and ghcjsHEAD
Date: Fri, 11 Aug 2017 18:40:22 +0000
Message-ID: <28098.c321888931@nixpkgs.nixlore.dev>
In-Reply-To: <28098@nixpkgs.nixlore.dev>
References: <28098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28098#issuecomment-321888931
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/haskell/cabal/issues/3987

Seems a simpler solution would be to pass `--install-base-libraries` instead of `--solver topdown` to cabal.
