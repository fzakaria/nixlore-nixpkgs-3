From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-nginx-exporter: switch to official version & general prometheus-exporters cleanup
Date: Fri, 19 Jul 2019 19:00:12 +0000
Message-ID: <65088.rc305486347@nixpkgs.nixlore.dev>
In-Reply-To: <65088.rc305485344@nixpkgs.nixlore.dev>
References: <65088@nixpkgs.nixlore.dev> <65088.rc305485344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65088#discussion_r305486347
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/nginx-exporter.nix b/pkgs/servers/monitoring/prometheus/nginx-exporter.nix
> @@ -2,23 +2,25 @@
> [...]
>  
> -  goDeps = ./nginx-exporter_deps.nix;
> -
>    meta = with stdenv.lib; {
> -    description = "Metrics relay from nginx stats to Prometheus";
> -    homepage = https://github.com/discordianfish/nginx_exporter;
> -    license = licenses.mit;
> +    description = " NGINX Prometheus Exporter for NGINX and NGINX Plus ";

Oh, I didn't notice the phrasing before. It's copy-pasta from the official repo's description: https://github.com/nginxinc/nginx-prometheus-exporter
