From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zabbix-agent 3.4
Date: Sat, 05 May 2018 05:32:28 +0000
Message-ID: <39925.rc186253230@nixpkgs.nixlore.dev>
In-Reply-To: <39925.patch.554e296c9fb4@nixpkgs.nixlore.dev>
References: <39925@nixpkgs.nixlore.dev> <39925.patch.554e296c9fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39925#discussion_r186253230
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13002,6 +13002,7 @@ with pkgs;
>  
>    zabbix20 = callPackage ../servers/monitoring/zabbix/2.0.nix { };
>    zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
> +  zabbix34 = callPackage ../servers/monitoring/zabbix/3.4.nix { };

Do you know if zabbix34 is backwards compatible? If so, I think we would want to make this the default "zabbix" attribute (the top "zabbix" is still at 1.8!)/
