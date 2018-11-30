From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix 4 broken builds in python-unstable
Date: Fri, 30 Nov 2018 21:56:16 +0000
Message-ID: <51279.rc238014721@nixpkgs.nixlore.dev>
In-Reply-To: <51279.rc237924545@nixpkgs.nixlore.dev>
References: <51279@nixpkgs.nixlore.dev> <51279.rc237924545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51279#discussion_r238014721
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -16,6 +16,7 @@
>  buildPythonPackage rec {
>    pname = "gidgethub";
>    version = "3.0.0";
> +  format = "flit";

Should be ready to merge if this is fine.
