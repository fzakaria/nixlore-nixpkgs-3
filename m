From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey: init at 0.1.3
Date: Fri, 21 Feb 2020 13:07:27 +0000
Message-ID: <79281.rc382571380@nixpkgs.nixlore.dev>
In-Reply-To: <79281.patch.180b61b04757@nixpkgs.nixlore.dev>
References: <79281@nixpkgs.nixlore.dev> <79281.patch.180b61b04757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79281#discussion_r382571380
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hey/default.nix b/pkgs/tools/networking/hey/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, lib, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +    pname = "hey";

Indentation seems to be off?
