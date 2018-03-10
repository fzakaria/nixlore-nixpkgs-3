From: "MtP76" <MtP76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Sat, 10 Mar 2018 09:56:40 +0000
Message-ID: <35545.rc173617666@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc170458571@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc170458571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r173617666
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

Should there be also year in "version number"? I set package name to photoflow-unstable-2018-03-06 and amended commit message according.
