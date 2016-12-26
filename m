From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Prometheus exporters
Date: Mon, 26 Dec 2016 08:28:41 +0000
Message-ID: <21422.rc93851121@nixpkgs.nixlore.dev>
In-Reply-To: <21422.patch.23c6b55ced9e@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev> <21422.patch.23c6b55ced9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422#discussion_r93851121
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/varnish-exporter.nix b/pkgs/servers/monitoring/prometheus/varnish-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  goDeps = ./varnish-exporter_deps.nix;
> +
> +  meta = {
> +    homepage = "https://github.com/jonnenauha/prometheus_varnish_exporter";
> +    description = "Varnish exporter for Prometheus";
> +    license = lib.licenses.mit;

Do you want to maintain this package?
