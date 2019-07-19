From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-nginx-exporter: switch to official version & general prometheus-exporters cleanup
Date: Fri, 19 Jul 2019 18:57:04 +0000
Message-ID: <65088.rc305485344@nixpkgs.nixlore.dev>
In-Reply-To: <65088.patch.86c884fb5bd5@nixpkgs.nixlore.dev>
References: <65088@nixpkgs.nixlore.dev> <65088.patch.86c884fb5bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65088#discussion_r305485344
X-GitHub-Login: benley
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

```suggestion
    description = "Prometheus Exporter for NGINX and NGINX Plus";
```
