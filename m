From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.dlib: 19.13 -> 19.16
Date: Mon, 29 Oct 2018 13:58:56 +0000
Message-ID: <49070.c433919820@nixpkgs.nixlore.dev>
In-Reply-To: <49070@nixpkgs.nixlore.dev>
References: <49070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49070#issuecomment-433919820
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the entire setup is somehow weird: although we have a working artifact on Hydra I can break the build of `dlib-19.13-python3.6` by appending a noop in a hook to alter the derivation hash.

Building this manually using `nix-shell -A` works perfectly fine though.
