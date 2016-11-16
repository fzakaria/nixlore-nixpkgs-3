From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: Add ghc-8.0 stage2 packages, update shims.
Date: Wed, 16 Nov 2016 13:58:19 +0000
Message-ID: <20442.c260952839@nixpkgs.nixlore.dev>
In-Reply-To: <20442@nixpkgs.nixlore.dev>
References: <20442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20442#issuecomment-260952839
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need ghcjs-compiled Cabal? Unlike upstream ghcjs, we use normal ghc-compile Cabal. Otherwise seems fine to me.

@shlevy ghcjs has a bunch of patches it applies to these packages, so they don't quite match upstream.
