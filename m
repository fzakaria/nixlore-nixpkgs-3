From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-unifi-exporter: init at 0.4.0
Date: Fri, 10 Mar 2017 17:41:07 +0000
Message-ID: <23718.rc105448622@nixpkgs.nixlore.dev>
In-Reply-To: <23718.rc105433770@nixpkgs.nixlore.dev>
References: <23718@nixpkgs.nixlore.dev> <23718.rc105433770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23718#discussion_r105448622
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/unifi-exporter.nix b/nixos/modules/services/monitoring/prometheus/unifi-exporter.nix
> @@ -0,0 +1,103 @@
> [...]
> +        '';
> +      };
> +
> +      unifiInsecure = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Do not verify TLS certificate for UniFi Controller API.

Good point I will clarify the documentation on this.
