From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl service pack
Date: Tue, 09 Aug 2016 17:16:39 +0000
Message-ID: <16217.c238623781@nixpkgs.nixlore.dev>
In-Reply-To: <16217@nixpkgs.nixlore.dev>
References: <16217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16217#issuecomment-238623781
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome to hear!! [Here](https://github.com/dvc94ch/nixpkgs/blob/cbed298a1fcefe9bb8fc652e23fb4e9c022ffd3e/pkgs/stdenv/linux/make-bootstrap-tools.nix#L16) I make a change to bootstrap tools to use the gcc-musl toolchain instead of the musl gcc wrapper. If memory servers me correctly nix-build .../make-bootstrap-tools.nix errors. I think it was related to the linux-headers and libgcc, but it's been a while...
