From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keybase: 1.0.22 -> 1.0.27-20170726114412.8169d66
Date: Sun, 06 Aug 2017 14:02:41 +0000
Message-ID: <27936.rc131543683@nixpkgs.nixlore.dev>
In-Reply-To: <27936.patch.2227d03d3e9a@nixpkgs.nixlore.dev>
References: <27936@nixpkgs.nixlore.dev> <27936.patch.2227d03d3e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27936#discussion_r131543683
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
> @@ -12,8 +12,8 @@ buildGoPackage rec {
>    src = fetchFromGitHub {
>      owner  = "keybase";
>      repo   = "client";
> -    rev    = "v${version}";
> -    sha256 = "1642d11gjgkdklppmm1j3vwc2r3qg9qqw5x07jnqs819i57mr47f";
> +    rev    = "8169d666e2a4d920da7025170baccde336fce11d";

Please also add a short explanation from your pull request here as well, so future maintainers know which version to update to.
