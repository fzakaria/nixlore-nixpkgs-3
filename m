From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 12:31:30 +0000
Message-ID: <59111.rc280755724@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280528935@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280528935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280755724
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  # latest version that runs without errors
> +  # https://github.com/ssbc/patchwork/issues/972
> +  version = "3.11.4";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "patchwork-${version}";

```
error: derivation name missing
```
