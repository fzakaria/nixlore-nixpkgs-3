From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHCJS: Fix GHCJS with haddock-library-1.4.3
Date: Mon, 02 Apr 2018 04:24:16 +0000
Message-ID: <37842.c377851594@nixpkgs.nixlore.dev>
In-Reply-To: <37842@nixpkgs.nixlore.dev>
References: <37842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37842#issuecomment-377851594
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti This works now. Tested with `ghcjs-dom-hello` (with `cabal2nix --compiler ghcjs`), which successfully runs in Firefox.
