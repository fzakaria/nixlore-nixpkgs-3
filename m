From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teyjus: fix build by using omake from ocaml 4.02 package set
Date: Sun, 02 Dec 2018 17:19:57 +0000
Message-ID: <51345.c443524213@nixpkgs.nixlore.dev>
In-Reply-To: <51345@nixpkgs.nixlore.dev>
References: <51345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51345#issuecomment-443524213
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle it could have also been changed to build against Ocaml 4.02, but since this is an Ocaml build system I don't think there's a strong reason to keep an older version around in `all-packages.nix` (it has no reverse dependencies), so I've removed it.
