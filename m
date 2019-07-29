From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsctl: init at 0.15.4
Date: Mon, 29 Jul 2019 06:28:00 +0000
Message-ID: <63960.rc308071179@nixpkgs.nixlore.dev>
In-Reply-To: <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
References: <63960@nixpkgs.nixlore.dev> <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63960#discussion_r308071179
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "gsctl";
> +  name = "${pname}-${version}";

```suggestion
```

automatically set when those attributes `pname` and `version` are set.
