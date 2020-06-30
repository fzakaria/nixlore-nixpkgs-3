From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:41:05 +0000
Message-ID: <50891.rc447514397@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447385820@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447385820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447514397
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tinydns.nix b/nixos/tests/tinydns.nix
> @@ -1,26 +1,71 @@
> -import ./make-test-python.nix ({ lib, ...} : {
> +import ./make-test.nix ({ pkgs, lib, ... }:

Okay, I'll address that. Wasn't the case, when I first submitted this PR in Feb 2019. :)
