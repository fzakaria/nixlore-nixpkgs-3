From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Mon, 27 Feb 2017 00:06:54 +0000
Message-ID: <22764.rc103122099@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc103105550@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc103105550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r103122099
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,63 @@
> [...]
> +  to the modules path (eg. &lt;nixpkgs/nixos/modules&gt; for nixos).
> +  </para>
> +
> +<programlisting>
> +{ config, lib, pkgs, ... }:
> +
> +{
> +  disabledModules = [ "services/databases/postgresql.nix" ];

done
