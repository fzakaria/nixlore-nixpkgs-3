From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Tue, 12 Mar 2024 15:12:40 +0000
Message-ID: <3192.c1991886334@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-1991886334
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does [`system.etc.overlay.mutable`](https://search.nixos.org/options?channel=unstable&show=system.etc.overlay.mutable&from=0&size=50&sort=relevance&type=packages&query=system.etc.overlay) introduced in #270727 resolves this?

I personally haven't tried it yet, because it does not work with secret management tools like `sops-nix`. 
However, based on the description, it seems to be the solution this issue requires.
