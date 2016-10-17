From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Mon, 17 Oct 2016 08:53:13 +0000
Message-ID: <19582.rc83600184@nixpkgs.nixlore.dev>
In-Reply-To: <19582.patch.e064333fa438@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev> <19582.patch.e064333fa438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#discussion_r83600184
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetch-one-of/default.nix b/pkgs/build-support/fetch-one-of/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, fetchers }:
> +
> +# Similar to fetchdata but allows to switch on an attribute
> +#
> +# Example usage:
> +#
> +#     fetchmulti stdenv.system {

`fetchmulti` -> `fetchOneOf`?
