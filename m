From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc841.either fails to build
Date: Sat, 10 Mar 2018 00:35:54 +0000
Message-ID: <36374.c371984367@nixpkgs.nixlore.dev>
In-Reply-To: <36374@nixpkgs.nixlore.dev>
References: <36374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36374#issuecomment-371984367
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire Can you use your script to pin `either` to the latest release (5)? It doesn't seem to depend on `free` anymore.
