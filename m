From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkd: dontStrip as a workaround for binutils strip problem
Date: Wed, 30 May 2018 06:18:21 +0000
Message-ID: <41226.rc191652552@nixpkgs.nixlore.dev>
In-Reply-To: <41226.rc191597770@nixpkgs.nixlore.dev>
References: <41226@nixpkgs.nixlore.dev> <41226.rc191597770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41226#discussion_r191652552
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -84,6 +84,9 @@ stdenv.mkDerivation rec {
>  
>    installFlags = "prefix=$(out)";
>  
> +  # Workaround for https://github.com/NixOS/nixpkgs/issues/40397

Done
