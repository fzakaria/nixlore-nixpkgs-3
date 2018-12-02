From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teyjus: fix build by using omake from ocaml 4.02 package set
Date: Sun, 02 Dec 2018 08:45:50 +0000
Message-ID: <51345.c443491420@nixpkgs.nixlore.dev>
In-Reply-To: <51345@nixpkgs.nixlore.dev>
References: <51345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51345#issuecomment-443491420
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `omake_rc1` should be removed from `all-packages.nix`, since it is broken.
