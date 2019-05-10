From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.14.0 -> 1.15.0
Date: Fri, 10 May 2019 00:19:10 +0000
Message-ID: <61196.r235880301@nixpkgs.nixlore.dev>
In-Reply-To: <61196@nixpkgs.nixlore.dev>
References: <61196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61196#pullrequestreview-235880301
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine on my machine with:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/dtzWill/nixpkgs/archive/update/mupdf-1.15.0.tar.gz"; }) {}; pkgs.mupdf)'
```
And I can view a PDF with it. It seemed to produce only one output (bin), though that might be a `nix build` thing?

Reviewed-by: endgame <endgame@users.noreply.github.com>
