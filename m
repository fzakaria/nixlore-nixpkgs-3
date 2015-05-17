From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 18:00:32 +0000
Message-ID: <7869.c102829294@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102829294
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this first issue might be that a module use the `modulesPath` argument, which is restored because there is no good substitute for it yet.
