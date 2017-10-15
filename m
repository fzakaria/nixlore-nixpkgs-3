From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs/ghcjsHEAD: Use separate patch files to fix build of ghcjs
Date: Sun, 15 Oct 2017 17:54:50 +0000
Message-ID: <30214.c336728914@nixpkgs.nixlore.dev>
In-Reply-To: <30214@nixpkgs.nixlore.dev>
References: <30214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30214#issuecomment-336728914
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could download the `cabal-install-2.0` related part of the patch from https://github.com/ghcjs/ghcjs/commit/3c10d16c8e5333a4e0926486db668c2176caad02 but since we still need the rest of the patch, I don’t think this provides a substantial benefit.
