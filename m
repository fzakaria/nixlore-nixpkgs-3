From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j: 3.4.10 -> 3.5.2
Date: Fri, 01 Feb 2019 15:03:19 +0000
Message-ID: <55047.rc253080104@nixpkgs.nixlore.dev>
In-Reply-To: <55047.rc253055085@nixpkgs.nixlore.dev>
References: <55047@nixpkgs.nixlore.dev> <55047.rc253055085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55047#discussion_r253080104
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
> @@ -0,0 +1,20 @@
> +import ./make-test.nix {
> +  name = "neo4j";
> +
> +  nodes = {
> +    master =
> +      { pkgs, ... }:

done!
