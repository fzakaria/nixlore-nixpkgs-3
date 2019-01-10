From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 21:00:09 +0000
Message-ID: <53769.rc246919054@nixpkgs.nixlore.dev>
In-Reply-To: <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246919054
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ unzip ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included";
> +    license = licenses.gpl3;
> +    meta.platforms = platforms.all;

```suggestion
    platforms = platforms.all;
```
