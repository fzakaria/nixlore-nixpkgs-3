From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copper: init at 4.4
Date: Mon, 24 Aug 2020 07:46:05 +0000
Message-ID: <88545.rc475402479@nixpkgs.nixlore.dev>
In-Reply-To: <88545.patch.bf9df7451173@nixpkgs.nixlore.dev>
References: <88545@nixpkgs.nixlore.dev> <88545.patch.bf9df7451173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88545#discussion_r475402479
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/copper/default.nix b/pkgs/development/compilers/copper/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv
> +, fetchurl
> +, libffi
> +}:
> +stdenv.mkDerivation rec {
> +  name = "copper";

```suggestion
  pname = "copper";
```
