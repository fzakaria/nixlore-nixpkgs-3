From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-process-exporter: init at 0.5.0
Date: Thu, 05 Sep 2019 12:02:49 +0000
Message-ID: <68131.rc321219536@nixpkgs.nixlore.dev>
In-Reply-To: <68131.rc321172494@nixpkgs.nixlore.dev>
References: <68131@nixpkgs.nixlore.dev> <68131.rc321172494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68131#discussion_r321219536
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/process-exporter.nix b/pkgs/servers/monitoring/prometheus/process-exporter.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  goPackagePath = "github.com/ncabatoff/process-exporter";
> +
> +  goDeps = ./process-exporter_deps.nix;
> +
> +  src = fetchFromGitHub {
> +    owner = "ncabatoff";
> +    repo = "process-exporter";

Thanks, fixed.
