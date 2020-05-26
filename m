From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reuse: 0.7.0 -> 0.11.0
Date: Tue, 26 May 2020 09:50:37 +0000
Message-ID: <88686.rc430291747@nixpkgs.nixlore.dev>
In-Reply-To: <88686.patch.dde073abf8ae@nixpkgs.nixlore.dev>
References: <88686@nixpkgs.nixlore.dev> <88686.patch.dde073abf8ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88686#discussion_r430291747
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/reuse/default.nix b/pkgs/tools/package-management/reuse/default.nix
> @@ -4,13 +4,13 @@ with python3Packages;
>  
>  buildPythonApplication rec {
>    pname = "reuse";
> -  version = "0.7.0";
> +  version = "0.10.1";

A newer version was released in the meantime.
