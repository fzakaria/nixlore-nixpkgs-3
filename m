From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus: Split options listenAddress and port
Date: Tue, 19 May 2020 09:40:06 +0000
Message-ID: <87700.rc427168380@nixpkgs.nixlore.dev>
In-Reply-To: <87700.patch.e1d80de838d3@nixpkgs.nixlore.dev>
References: <87700@nixpkgs.nixlore.dev> <87700.patch.e1d80de838d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87700#discussion_r427168380
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -489,9 +489,17 @@ in {
>        '';
>      };
>  
> +    port = mkOption {
> +      type = types.int;

`types.port`
