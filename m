From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: init at 3.4.2_Z7550-02501
Date: Tue, 03 Dec 2019 19:01:49 +0000
Message-ID: <74814.rc353364352@nixpkgs.nixlore.dev>
In-Reply-To: <74814.rc353328171@nixpkgs.nixlore.dev>
References: <74814@nixpkgs.nixlore.dev> <74814.rc353328171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74814#discussion_r353364352
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/hpe-ltfs/default.nix b/pkgs/tools/backup/hpe-ltfs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ 
> +    fuse icu pkgconfig libxml2 libuuid
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "HPE LTO Filesystem (LTFS)-mount LTO tapes file filesystems";
> +    homepage = https://support.hpe.com/hpesc/public/km/product/1009214665/Product;
> +    license = licenses.gpl2;

README also has
```
This file is part of the HPE Linear Tape File System package.  HPE LTFS is
free software; you can redistribute it and/or modify it under the terms
of the GNU Lesser General Public License as published by the Free Software
Foundation, version 2.1 of the License.
```
