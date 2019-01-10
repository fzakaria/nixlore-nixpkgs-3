From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 21:56:11 +0000
Message-ID: <53769.rc246935221@nixpkgs.nixlore.dev>
In-Reply-To: <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246935221
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [ unzip ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A bundle of scripts for using Bio-Formats on the command line with bioformats_package.jar already included";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl2;
```
https://github.com/openmicroscopy/bioformats/blob/1b39cedbc7744731f1c40cebfef3182ac88c11d2/LICENSE.txt
http://downloads.openmicroscopy.org/bio-formats/5.9.2/artifacts/bioformats-5.9.2.tar.xz
