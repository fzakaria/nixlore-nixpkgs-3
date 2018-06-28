From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git fails on /nix/var/nix/db is not writeable
Date: Thu, 28 Jun 2018 08:37:42 +0000
Message-ID: <38150.c400958064@nixpkgs.nixlore.dev>
In-Reply-To: <38150@nixpkgs.nixlore.dev>
References: <38150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38150#issuecomment-400958064
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same error and it turned out it was caused by using the nix 1 version of `nix-prefetch-url` on a nix 2 host. Upgrading to nix 2 fixed it.
I guess this issue can be closed.
