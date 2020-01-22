From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Wed, 22 Jan 2020 13:16:55 +0000
Message-ID: <78189.rc369552296@nixpkgs.nixlore.dev>
In-Reply-To: <78189.patch.04bf042e2f57@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev> <78189.patch.04bf042e2f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#discussion_r369552296
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rar2fs/default.nix b/pkgs/tools/filesystems/rar2fs/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    url = "https://github.com/hasse69/rar2fs/releases/download/v${version}/rar2fs-${version}.tar.gz";
> +    sha256 = "02m8ihz34qnrv57lrif1qr8ch21fg66cyjmk40gafn8zngnqfwlj";
> +  };
> +
> +  meta = {
> +    description = "FUSE file system for reading RAR archives";
> +    homepage = https://hasse69.github.io/rar2fs/;
> +    license = licenses.unfree;

You can use `gpl3Plus` here if you depend on `unrar` ;)
