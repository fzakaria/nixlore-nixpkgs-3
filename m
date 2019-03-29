From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacks: init at 2.3e
Date: Fri, 29 Mar 2019 13:59:36 +0000
Message-ID: <58538.rc270419271@nixpkgs.nixlore.dev>
In-Reply-To: <58538.patch.e7899d2a001d@nixpkgs.nixlore.dev>
References: <58538@nixpkgs.nixlore.dev> <58538.patch.e7899d2a001d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58538#discussion_r270419271
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/stacks/default.nix b/pkgs/applications/science/biology/stacks/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, zlib }:
> +    
> +stdenv.mkDerivation rec {
> +  name = "stacks-${version}";
> +  version = "2.2";

Is there a particular reason that you use 2.2 and not the latest version 2.3e?
