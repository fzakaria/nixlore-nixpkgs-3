From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "With-packages" wrapper for GHC does not wrap Haddock
Date: Thu, 15 Mar 2018 06:34:23 +0000
Message-ID: <36976.c373275087@nixpkgs.nixlore.dev>
In-Reply-To: <36976@nixpkgs.nixlore.dev>
References: <36976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36976#issuecomment-373275087
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, the resulting haddock is just a symlink to the generic (ghc-8.2) haddock, which does not point its -B flag at the combined set from ghcWithPackages. I wonder how difficult that would be to fix...
