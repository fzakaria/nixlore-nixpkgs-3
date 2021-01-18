From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcpj1100dw-cups: init at 1.0.5-0
Date: Mon, 18 Jan 2021 11:33:23 +0000
Message-ID: <72758.rc559502271@nixpkgs.nixlore.dev>
In-Reply-To: <72758.patch.42ac4864820e@nixpkgs.nixlore.dev>
References: <72758@nixpkgs.nixlore.dev> <72758.patch.42ac4864820e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72758#discussion_r559502271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/dcpj1100dw/default.nix b/pkgs/misc/cups/drivers/dcpj1100dw/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  name = "dcpj1100dw-cups-${version}";
> +  version = "1.0.5-0";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  phases = [ "installPhase" ];

```suggestion
```
