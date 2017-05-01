From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfg-repo-cleaner: init -> 1.12.15
Date: Mon, 01 May 2017 20:10:59 +0000
Message-ID: <25396.c298419736@nixpkgs.nixlore.dev>
In-Reply-To: <25396@nixpkgs.nixlore.dev>
References: <25396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25396#issuecomment-298419736
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars cool, thanks! Note that cregit will still not build on Hydra until the purity issue is resolved. To test what would happen on Hydra, run `nix-build` with `--option build-use-sandbox true`, which will disable all network connectivity from the builder.
