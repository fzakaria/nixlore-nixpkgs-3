From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Tue, 10 Dec 2019 19:31:47 +0000
Message-ID: <74761.rc356234817@nixpkgs.nixlore.dev>
In-Reply-To: <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev> <74761.patch.6fbb76cf7664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#discussion_r356234817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-extra_veth.nix b/nixos/tests/containers-extra_veth.nix
> @@ -1,7 +1,7 @@
>  # Test for NixOS' container support.
>  
> -import ./make-test.nix ({ pkgs, ...} : {
> -  name = "containers-bridge";
> +import ./make-test-python.nix ({ pkgs, ...} : {
> +  name = "containers-extra_veth";

Nice catch, thanks!
