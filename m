From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raylib: Init at 2.6.0
Date: Tue, 31 Mar 2020 18:43:32 +0000
Message-ID: <83861.rc401134201@nixpkgs.nixlore.dev>
In-Reply-To: <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev> <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861#discussion_r401134201
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraylib/default.nix b/pkgs/development/libraries/libraylib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "2.6.0";
> +  name = "raylib-${version}";
> +  hash = "494e95eaf8daf3f086116dfd6a5fd2e9a2166fc744eabf4f3067bf887d4fb5ef";
> +in
> +stdenv.mkDerivation {
> +  inherit name;
> +
> +  meta = {

And usually `meta` is put at the end.
