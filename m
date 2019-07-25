From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Thu, 25 Jul 2019 05:33:37 +0000
Message-ID: <49866.rc307121250@nixpkgs.nixlore.dev>
In-Reply-To: <49866.rc307027573@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.rc307027573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r307121250
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph.nix b/nixos/tests/ceph.nix
> @@ -1,4 +1,4 @@
> -import ./make-test.nix ({pkgs, ...}: rec {
> +import ./make-test.nix ({pkgs, lib, ...}: rec {
>    name = "All-in-one-basic-ceph-cluster";
>    meta = with pkgs.stdenv.lib.maintainers; {
>      maintainers = [ lejonet ];

I guess I should add myself to maintainers. So yes, I want to be a maintainer.
