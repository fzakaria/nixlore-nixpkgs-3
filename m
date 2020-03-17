From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 05:36:55 +0000
Message-ID: <82753.rc393453900@nixpkgs.nixlore.dev>
In-Reply-To: <82753.patch.1e343d1638aa@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.patch.1e343d1638aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r393453900
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/engelsystem/default.nix b/pkgs/servers/web-apps/engelsystem/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  stdenv
> +, fetchzip
> +, php
> +}:

There are two styles in widespread use in Nixpkgs

```nix
{ stdenv
, fetchzip
, php
}:
```

```nix
{ stdenv, fetchzip, php }:
```

Please use one of these styles.
