From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.7.3 -> 7.0.0
Date: Wed, 20 May 2020 16:39:41 +0000
Message-ID: <88242.rc428155730@nixpkgs.nixlore.dev>
In-Reply-To: <88242.patch.3d2def38ae89@nixpkgs.nixlore.dev>
References: <88242@nixpkgs.nixlore.dev> <88242.patch.3d2def38ae89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88242#discussion_r428155730
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -1,8 +1,8 @@
> [...]
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "grafana";
> -  version = "6.7.3";
> +  version = "7.0.0";
>  
>    goPackagePath = "github.com/grafana/grafana";

I believe `goPackagePath` is not needed anymore as you switched to `buildGoModule`
