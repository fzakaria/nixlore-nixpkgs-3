From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minio exporter
Date: Sun, 08 Oct 2017 13:10:10 +0000
Message-ID: <30216.rc143354223@nixpkgs.nixlore.dev>
In-Reply-To: <30216.rc143351759@nixpkgs.nixlore.dev>
References: <30216@nixpkgs.nixlore.dev> <30216.rc143351759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30216#discussion_r143354223
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/minio-exporter.nix b/nixos/modules/services/monitoring/prometheus/minio-exporter.nix
> @@ -0,0 +1,107 @@
> [...]
> +          Address to listen on for web interface and telemetry.
> +        '';
> +      };
> +
> +      minioAddress = mkOption {
> +        type = types.str;
> +        example = "https://10.0.0.1:9000";
> +        description = ''

Done, it now also takes the Keys from the minio configuration.
