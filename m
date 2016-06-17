From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: include goDeps in nix-shell GOPATH
Date: Fri, 17 Jun 2016 16:39:30 +0000
Message-ID: <16297.c226818931@nixpkgs.nixlore.dev>
In-Reply-To: <16297@nixpkgs.nixlore.dev>
References: <16297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16297#issuecomment-226818931
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at the difference between this as #15490 and I don't understand the change. I didn't need the shell hook to add the dependencies to the `GOPATH` when I tried this before. I suspect they end up on the path twice now?
