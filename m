From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Add support for GHCJS
Date: Sun, 28 Dec 2014 02:49:57 +0000
Message-ID: <5463.c68196669@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463#issuecomment-68196669
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Our version of the `webkit` Haskell package (0.13.0.3) is too old to use with `ghcjsDom` > 0.1.1.1 (see https://github.com/ghcjs/ghcjs-dom/issues/4).
- Only `ghcjsDom` >= 0.1.1.3 will work with the latest revision of GHCJS (see https://github.com/ghcjs/ghcjs-dom/commit/a9871cbd6e72a3bc97b7c147b972f0ead6d91726).

I'm going to pull in the latest `webkit`. If it causes problems, I suppose I can bring back `ghcjsDom` 0.1.1.1 _just_ for GHC.
