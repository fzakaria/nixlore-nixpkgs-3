From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Thu, 07 Nov 2019 21:27:49 +0000
Message-ID: <71797.rc343883350@nixpkgs.nixlore.dev>
In-Reply-To: <71797.rc337975766@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.rc337975766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r343883350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -0,0 +1,370 @@
> [...]
> +          "azure.cli.telemetry"
> +          "azure.cli.core"
> +        ];
> +      };
> +
> +      azure-cli-telemetry = buildAzureCliPackage {
> +        pname = "azure-cli-telemetry";
> +        version = "1.0.4"; # might be wrong, but doesn't really matter

for now, I'm fine with this until I think of a better way to update it
