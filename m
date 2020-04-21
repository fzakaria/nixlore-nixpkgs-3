From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.17.1 -> 2.17.2
Date: Tue, 21 Apr 2020 02:24:37 +0000
Message-ID: <85615.rc411821005@nixpkgs.nixlore.dev>
In-Reply-To: <85615.patch.0cd48c19f6c4@nixpkgs.nixlore.dev>
References: <85615@nixpkgs.nixlore.dev> <85615.patch.0cd48c19f6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85615#discussion_r411821005
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -1,7 +1,7 @@
>  { lib, go, buildGoPackage, fetchFromGitHub, mkYarnPackage }:
>  
>  let
> -  version = "2.17.1";
> +  version = "2.17.2";

I think you forgot to update the src `sha256`
