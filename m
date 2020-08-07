From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Fri, 07 Aug 2020 17:13:55 +0000
Message-ID: <48740.rc467166890@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467166890
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +                types = [ "GR" "BS" "CS" "SKY" ];
> +                dvbDevicePath = "/dev/dvb/adapterX/dvrX";
> +              }
> +            ];
> +          '';
> +          description = ''
> +            Options which are added to tuners.yml. If none is specified, it will
> +            automatically be generated at runtime.

Upstream docs link here too, same for `channelSettings`
