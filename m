From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Thu, 09 Apr 2020 22:06:04 +0000
Message-ID: <84522.rc406504085@nixpkgs.nixlore.dev>
In-Reply-To: <84522.rc406490284@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev> <84522.rc406490284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#discussion_r406504085
X-GitHub-Login: emilazy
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

Seems you're right, the tagged commit is https://github.com/GrapheneOS/hardened_malloc/commit/87296f98547901bfcf431eaf8401c6f312192e2a which shouldn't apply to NixOS. I'll drop this commit before merge.
