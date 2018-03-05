From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Mon, 05 Mar 2018 23:23:51 +0000
Message-ID: <36359.rc172363674@nixpkgs.nixlore.dev>
In-Reply-To: <36359.patch.b8c3a16cd3e0@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev> <36359.patch.b8c3a16cd3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#discussion_r172363674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse-type/default.nix b/pkgs/development/python-modules/parse-type/default.nix
> @@ -6,21 +6,13 @@
>  
>  buildPythonPackage rec {
>    pname = "parse_type";
> -  version = "0.3.4";
> +  version = "0.4.2";

Can you make this a separate commit?
