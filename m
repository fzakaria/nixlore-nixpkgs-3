From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Wed, 23 Jan 2019 19:12:26 +0000
Message-ID: <48740.rc250333871@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r250333871
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,138 @@
> [...]
> +          example = [
> +            {
> +              name = "tuner-name";
> +              types = [ "GR" "BS" "CS" "SKY" ];
> +              dvbDevicePath = "/dev/dvb/adapterX/dvrX";
> +            }
> +          ];
> +          description = "Options which are added to tuners.yml";

Missing `.`, also for `logLevel`
