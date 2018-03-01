From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 01 Mar 2018 11:11:07 +0000
Message-ID: <35299.rc171526984@nixpkgs.nixlore.dev>
In-Reply-To: <35299.rc171427455@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev> <35299.rc171427455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#discussion_r171526984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph.nix b/nixos/tests/ceph.nix
> @@ -0,0 +1,140 @@
> +import ./make-test.nix ({pkgs, ...}: rec {
> +  name = "All-in-one-basic-ceph-cluster";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ lejonet ];

That handle (`lejonet`) does not exists in `lib/maintainers.nix`
