From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.vector: GHC hangs compiling test suite
Date: Tue, 25 Aug 2015 22:13:43 +0000
Message-ID: <9446.c134757432@nixpkgs.nixlore.dev>
In-Reply-To: <9446@nixpkgs.nixlore.dev>
References: <9446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9446#issuecomment-134757432
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I just didn't wait long enough. It finally got through that module after churning for about 10 minutes. There's probably a GHC bug underlying this but I now seriously doubt it's a NixOS issue so I'm closing this bug for now.
