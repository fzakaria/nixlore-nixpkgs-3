From: "MtP76" <MtP76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Thu, 08 Mar 2018 20:41:53 +0000
Message-ID: <35545.rc173284303@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc170458571@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc170458571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r173284303
X-GitHub-Login: MtP76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoflow/default.nix b/pkgs/applications/graphics/photoflow/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "photoflow-0.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "aferrero2707";
> +    repo = "PhotoFlow";
> +    rev = "914561fcb1ca97de4814c4024d9a76e4b435c2af";

Did this. Release is quite old already so I hope this is better but for example gtk3 did more worse on this.
