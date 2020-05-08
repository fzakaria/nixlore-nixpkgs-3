From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Fri, 08 May 2020 22:59:19 +0000
Message-ID: <82342.r408570857@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#pullrequestreview-408570857
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built `alacritty`, `ripgrep`, and `zoxide` locally and things work as expected. Even better: no more test binaries (`rg-edd1cb3b1163a7ff` and `integration-3cd6ef3798b37d0e`) show up in the result!

`alacritty` took 6m to build on this branch, and 7m17s on master. An improvement, I must say!

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
