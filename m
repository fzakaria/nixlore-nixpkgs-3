From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues building python36Packages.cython on hydra on aarch64
Date: Sat, 23 Jun 2018 14:18:33 +0000
Message-ID: <41673.c399681514@nixpkgs.nixlore.dev>
In-Reply-To: <41673@nixpkgs.nixlore.dev>
References: <41673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41673#issuecomment-399681514
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since last update of cython, it seems to build fine on hydra:
https://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.cython.aarch64-linux
https://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.cython.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/trunk/python36Packages.cython.aarch64-linux
https://hydra.nixos.org/job/nixpkgs/trunk/python36Packages.cython.x86_64-linux

And no longer hit the timeout.
