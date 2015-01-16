From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell-ng: don't use cpphs by default on darwin
Date: Fri, 16 Jan 2015 18:49:45 +0000
Message-ID: <5792.c70302082@nixpkgs.nixlore.dev>
In-Reply-To: <5792@nixpkgs.nixlore.dev>
References: <5792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5792#issuecomment-70302082
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti that's right, ghc-7.8.x added proper support for using `clang` as `cpp`, so `cpphs` should not be required.
