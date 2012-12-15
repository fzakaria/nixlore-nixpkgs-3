From: "kosmikus" <kosmikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perhaps ghcWithPackages should change the GHC.Paths module
Date: Sat, 15 Dec 2012 19:37:55 +0000
Message-ID: <213.c11409347@nixpkgs.nixlore.dev>
In-Reply-To: <213@nixpkgs.nixlore.dev>
References: <213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213#issuecomment-11409347
X-GitHub-Login: kosmikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to indicate that we could fix it by patching the wrapper(s) without touching ghc-paths in strange ways. I will look into it.
