From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: 3.0.0 -> 3.2.0
Date: Thu, 11 Jul 2019 12:35:16 +0000
Message-ID: <64585.rc302517630@nixpkgs.nixlore.dev>
In-Reply-To: <64585.patch.2d70cb58b29d@nixpkgs.nixlore.dev>
References: <64585@nixpkgs.nixlore.dev> <64585.patch.2d70cb58b29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64585#discussion_r302517630
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archiver/default.nix b/pkgs/applications/misc/archiver/default.nix
> @@ -1,26 +1,24 @@
> [...]
> +    sha256 = "1kq2cyhbniwdabk426j493cs8d4nj35vmznm9031rrdd9ln5h9gl";
>    };
>  
> -  goDeps = ./deps.nix;
> +  modSha256 = "13vwgqpw7ypq6mrvwmnl8n38x0h89ymryrrzkf7ya478fp00vclj";
>  
>    meta = with lib; {
>      description = "Easily create and extract .zip, .tar, .tar.gz, .tar.bz2, .tar.xz, .tar.lz4, .tar.sz, and .rar (extract-only) files with Go";

```suggestion
    description = "Easily create & extract archives, and compress & decompress files of various formats";
```
