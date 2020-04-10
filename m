From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 9.1 -> 9.1.2
Date: Fri, 10 Apr 2020 21:25:56 +0000
Message-ID: <84925.rc406950693@nixpkgs.nixlore.dev>
In-Reply-To: <84925.rc406908911@nixpkgs.nixlore.dev>
References: <84925@nixpkgs.nixlore.dev> <84925.rc406908911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84925#discussion_r406950693
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -16,7 +16,7 @@
>  
>  in stdenv.mkDerivation {
>  
> -  name = "ghidra-9.1";
> +  name = "ghidra-9.1.2";
>  
>    src = fetchurl {

oops
