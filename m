From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Leksah
Date: Tue, 31 Mar 2015 11:31:10 +0000
Message-ID: <7063.c88053813@nixpkgs.nixlore.dev>
In-Reply-To: <7063@nixpkgs.nixlore.dev>
References: <7063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7063#issuecomment-88053813
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm compiling it right now -- we need bigger changes than I anticipated, namely old versions of `haddock-api` for GHC 7.8 and `jsaddle` workarounds. Speaking of which, would you mind me adding `configuration-ghc.nix` which would contain common fixes for GHC? This is needed because `jsaddle` has different dependencies based on its `ghcjs` flag (enabled by default) -- I want to override it and change dependencies for all GHCs but not for GHCJS.
