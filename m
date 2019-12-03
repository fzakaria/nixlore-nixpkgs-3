From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: init at 3.4.2_Z7550-02501
Date: Tue, 03 Dec 2019 18:54:30 +0000
Message-ID: <74814.rc353360728@nixpkgs.nixlore.dev>
In-Reply-To: <74814.rc353327256@nixpkgs.nixlore.dev>
References: <74814@nixpkgs.nixlore.dev> <74814.rc353327256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74814#discussion_r353360728
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/hpe-ltfs/default.nix b/pkgs/tools/backup/hpe-ltfs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "HPE LTO Filesystem (LTFS)-mount LTO tapes file filesystems";
> +    homepage = https://support.hpe.com/hpesc/public/km/product/1009214665/Product;
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.redvers ];
> +    platforms = platforms.linux;

I meant could you add a downloadPage attribute to the `meta` that's the nix-community repo?
