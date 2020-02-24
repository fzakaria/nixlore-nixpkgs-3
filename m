From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Mon, 24 Feb 2020 05:08:41 +0000
Message-ID: <80931.rc383087591@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383087591
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,34 @@
> +# This is a custom built smartdns package for NixOS.
> +
> +{ stdenv, fetchFromGitHub, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "smartdns";
> +  version = "29";

```suggestion
  version = "29";
  
```
