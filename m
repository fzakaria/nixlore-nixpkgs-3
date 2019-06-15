From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zabbix: adding zabbix proxy support
Date: Sat, 15 Jun 2019 00:37:47 +0000
Message-ID: <63130.rc294027608@nixpkgs.nixlore.dev>
In-Reply-To: <63130.patch.1a1c14dba8db@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev> <63130.patch.1a1c14dba8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130#discussion_r294027608
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/2.0.nix b/pkgs/servers/monitoring/zabbix/2.0.nix
> @@ -89,4 +89,31 @@ in
> [...]
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      inherit branch;
> +      description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
> +      homepage = https://www.zabbix.com/;
> +      license = licenses.gpl2;
> +      maintainers = [ maintainers.eelco ];

That might not be accurate anymore. You should either add yourself or confirm with the original author.
