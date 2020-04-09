From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 09 Apr 2020 21:33:42 +0000
Message-ID: <84522.rc406490284@nixpkgs.nixlore.dev>
In-Reply-To: <84522.patch.10dd3f3de0b3@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev> <84522.patch.10dd3f3de0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#discussion_r406490284
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene-hardened-malloc/default.nix b/pkgs/development/libraries/graphene-hardened-malloc/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "graphene-hardened-malloc";
> -  version = "2";
> +  version = "QQ2A.200405.005.2020.04.07.10";

Has the versioning policy changed? Integer releases used to be for standalone releases, while the others were more closely tied to grapheneos.
