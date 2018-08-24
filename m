From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nix 2.0 commands in nixos-rebuild
Date: Fri, 24 Aug 2018 17:38:38 +0000
Message-ID: <45595.c415829921@nixpkgs.nixlore.dev>
In-Reply-To: <45595@nixpkgs.nixlore.dev>
References: <45595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45595#issuecomment-415829921
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, and probably https://github.com/NixOS/nix/issues/1930, since most of the uses of `nix-build` rely on the path going to stdout.
