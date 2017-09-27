From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonfire: init at 0.0.7
Date: Wed, 27 Sep 2017 12:28:39 +0000
Message-ID: <29813.rc141326854@nixpkgs.nixlore.dev>
In-Reply-To: <29813.rc141238224@nixpkgs.nixlore.dev>
References: <29813@nixpkgs.nixlore.dev> <29813.rc141238224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29813#discussion_r141326854
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonfire/default.nix b/pkgs/tools/misc/bonfire/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, python3Packages, fetchFromGitHub }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {
> +  version = "0.0.7-20170119";

Thanks for reviewing @vyp . Rebased changes with just 20170119.
