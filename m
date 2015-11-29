From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Split into multiple derivations
Date: Sun, 29 Nov 2015 17:28:23 +0000
Message-ID: <11349.c160433432@nixpkgs.nixlore.dev>
In-Reply-To: <11349@nixpkgs.nixlore.dev>
References: <11349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11349#issuecomment-160433432
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it would be cleaner to submit the change to `pkgs/build-support/buildenv/default.nix` in a separate PR. That change is orthogonal to the one to nix-prefetch-scripts.
