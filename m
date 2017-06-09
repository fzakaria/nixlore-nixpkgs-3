From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: introduce nettools dependency
Date: Fri, 09 Jun 2017 12:32:41 +0000
Message-ID: <26439.rc121114514@nixpkgs.nixlore.dev>
In-Reply-To: <26439.rc121030073@nixpkgs.nixlore.dev>
References: <26439@nixpkgs.nixlore.dev> <26439.rc121030073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26439#discussion_r121114514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -58,6 +58,7 @@ pythonPackages.buildPythonApplication {
>      sane-backends
>      dbus
>      net_snmp
> +    nettools

Does adding `netools` to `propagatedBuildInputs`  actually have the wanted effect?
