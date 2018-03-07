From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding photoflow
Date: Wed, 07 Mar 2018 16:33:36 +0000
Message-ID: <35545.rc172903046@nixpkgs.nixlore.dev>
In-Reply-To: <35545.rc170458571@nixpkgs.nixlore.dev>
References: <35545@nixpkgs.nixlore.dev> <35545.rc170458571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35545#discussion_r172903046
X-GitHub-Login: jtojnar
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

[Reportedly](https://github.com/aferrero2707/PhotoFlow/issues/175#issuecomment-371162490, the stable branch is more stable then the release. Could you use commit https://github.com/aferrero2707/PhotoFlow/commit/-f9bbea183fa02412d1d17075955d2284eeaf8174 and name the package `photoflow-unstable-03-06`?
