From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prodigal: init at 2.6.3
Date: Fri, 19 Apr 2019 03:07:08 +0000
Message-ID: <59834.rc276891898@nixpkgs.nixlore.dev>
In-Reply-To: <59834.patch.3fc55eec0525@nixpkgs.nixlore.dev>
References: <59834@nixpkgs.nixlore.dev> <59834.patch.3fc55eec0525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59834#discussion_r276891898
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/prodigal/default.nix b/pkgs/applications/science/biology/prodigal/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "prodigal";
> +  version = "2.6.3";
> +  name = "${pname}-${version}";

`name` is obtained from `pname` https://github.com/NixOS/nixpkgs/pull/49398
```suggestion
```
