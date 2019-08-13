From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utsushi: init at 3.57.0
Date: Tue, 13 Aug 2019 19:36:20 +0000
Message-ID: <65223.rc313575998@nixpkgs.nixlore.dev>
In-Reply-To: <65223.rc313286913@nixpkgs.nixlore.dev>
References: <65223@nixpkgs.nixlore.dev> <65223.rc313286913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65223#discussion_r313575998
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/utsushi/patches/series b/pkgs/misc/drivers/utsushi/patches/series
> @@ -0,0 +1,3 @@
> +absolute-path-to-convert.patch
> +print-errors.patch
> +absolute_path_for_tesseract.patch

If the patches have to be modified in the future (there *are* updates of this driver, the last one was this year) it will be easier to do this with quilt and this file. But I agree this is a very small advantage.
