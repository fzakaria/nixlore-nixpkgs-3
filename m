From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6-14
Date: Sun, 23 Feb 2020 18:35:28 +0000
Message-ID: <77866.rc383027770@nixpkgs.nixlore.dev>
In-Reply-To: <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
References: <77866@nixpkgs.nixlore.dev> <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77866#discussion_r383027770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/hfsutils/default.nix b/pkgs/tools/filesystems/hfsutils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      urls = [
> +        "ftp://ftp.mars.org/pub/hfs/${pname}-${baseversion}.tar.gz"
> +        "http://deb.debian.org/debian/pool/main/h/${pname}/${pname}_${baseversion}.orig.tar.gz"
> +      ];
> +      sha256 = "0h4q51bjj5dvsmc2xx1l7ydii9jmfq5y066zkkn21fajsbb257dw";
> +    })
> +
> +    # Debian packaging files, for the patches

Please tell us what do the patches fix.
