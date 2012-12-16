From: "kosmikus" <kosmikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perhaps ghcWithPackages should change the GHC.Paths module
Date: Sun, 16 Dec 2012 12:41:54 +0000
Message-ID: <213.c11417271@nixpkgs.nixlore.dev>
In-Reply-To: <213@nixpkgs.nixlore.dev>
References: <213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213#issuecomment-11417271
X-GitHub-Login: kosmikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll try an approach that patches ghc-paths to allow taking paths from Nix-specific environment variables.
