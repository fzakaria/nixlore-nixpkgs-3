From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neopg: 0.0.4 -> 0.0.6
Date: Sun, 21 Apr 2019 09:14:58 +0000
Message-ID: <59942.rc277160347@nixpkgs.nixlore.dev>
In-Reply-To: <59942.rc277159998@nixpkgs.nixlore.dev>
References: <59942@nixpkgs.nixlore.dev> <59942.rc277159998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59942#discussion_r277160347
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/neopg/default.nix b/pkgs/tools/security/neopg/default.nix
> @@ -12,13 +12,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "neopg-${version}";
> -  version = "0.0.4";
> +  version = "0.0.5.2018-11-10";

Actually it should maybe even be `0.0.6pre2018-11-10` or similar, as `0.0.5` is dated from before the pointed-to commit https://github.com/das-labor/neopg/tree/v0.0.5
