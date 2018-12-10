From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing package fails to build (regression from 79b94624)
Date: Mon, 10 Dec 2018 15:07:09 +0000
Message-ID: <51825.c445847828@nixpkgs.nixlore.dev>
In-Reply-To: <51825@nixpkgs.nixlore.dev>
References: <51825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51825#issuecomment-445847828
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the build fails in the sandbox.

But it builds in a `nix-shell`, then correctly installs in `nixos-rebuild` :scream:

Related: https://github.com/golang/go/issues/16445 and https://github.com/golang/go/issues/16395

I don't think I'll be able to fix this.
