From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 03:25:45 +0000
Message-ID: <50891.rc447385820@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447385820
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tinydns.nix b/nixos/tests/tinydns.nix
> @@ -1,26 +1,71 @@
> -import ./make-test-python.nix ({ lib, ...} : {
> +import ./make-test.nix ({ pkgs, lib, ... }:

Please note that Perl tests [will be removed in NixOS 20.09](https://github.com/flokli/nixpkgs/commit/503dfbddf1baea81228b504682a91506eaa4ccda).
