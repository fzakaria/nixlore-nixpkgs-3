From: "kosmikus" <kosmikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perhaps ghcWithPackages should change the GHC.Paths module
Date: Sat, 15 Dec 2012 13:45:38 +0000
Message-ID: <213.c11403945@nixpkgs.nixlore.dev>
In-Reply-To: <213@nixpkgs.nixlore.dev>
References: <213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213#issuecomment-11403945
X-GitHub-Login: kosmikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an interesting idea. How exactly would you patch it though? To use some Nix-specific environment variable? If we do this, I would want a patch we can safely apply to all versions of GHC we install via Nix, whether withPackages is used or not.
