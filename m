From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Tue, 05 Dec 2017 23:39:56 +0000
Message-ID: <32365.c349478471@nixpkgs.nixlore.dev>
In-Reply-To: <32365@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#issuecomment-349478471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I used ``nix-env -f checkMeta.nix -qa --no-name --out-path --show-trace >/dev/null`` with [some code adapted from rebuild-amount.sh](http://sprunge.us/PHAP).
