From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wrap Haskell tools to find GHC packages
Date: Mon, 07 Jul 2014 14:58:26 +0000
Message-ID: <3017.c48189686@nixpkgs.nixlore.dev>
In-Reply-To: <3017@nixpkgs.nixlore.dev>
References: <3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3017#issuecomment-48189686
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the wrappers _do_ interfere with ghc-mod and Emacs. :-(

Other relevant links: https://github.com/NixOS/nixpkgs/commit/f9ebbc80a14d423481cfaca380ae8dc6dd4f14ee and https://github.com/kazu-yamamoto/ghc-mod/pull/276.
