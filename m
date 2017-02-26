From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Sun, 26 Feb 2017 14:10:02 +0000
Message-ID: <22764.rc103105550@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r103105550
X-GitHub-Login: nbp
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

nit: Add an introduction paragraph explaining each example.
