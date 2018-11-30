From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add bisect_ppx and bisect_ppx-ocamlbuild
Date: Fri, 30 Nov 2018 17:36:21 +0000
Message-ID: <51276.c443280008@nixpkgs.nixlore.dev>
In-Reply-To: <51276@nixpkgs.nixlore.dev>
References: <51276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51276#issuecomment-443280008
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution. These two files seem to have a lot in common. Can you try to factorize a bit the common parts? For instance, the `bisect_ppx-ocamlbuild` derivation could `inherit` a few attributes (`src`, `meta`, …) from the `bisect_ppx` derivation.
