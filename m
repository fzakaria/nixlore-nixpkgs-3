From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xhtml package still clash with that shipped with GHC 7.8.4
Date: Wed, 28 Jan 2015 03:33:57 +0000
Message-ID: <6012.c71775677@nixpkgs.nixlore.dev>
In-Reply-To: <6012@nixpkgs.nixlore.dev>
References: <6012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6012#issuecomment-71775677
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `xhtml = null` attribute to `ghc784Prefs` in `hakell-defaults.nix` allowed the build to
proceed.
