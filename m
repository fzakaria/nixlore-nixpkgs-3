From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support Canon iP72*0 and other printers - Work in progress, help needed
Date: Thu, 16 Apr 2020 07:58:29 +0000
Message-ID: <85325.rc409356692@nixpkgs.nixlore.dev>
In-Reply-To: <85325.rc409117809@nixpkgs.nixlore.dev>
References: <85325@nixpkgs.nixlore.dev> <85325.rc409117809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85325#discussion_r409356692
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  dontPatchELF = true;
> +
> +  meta = with lib; {
> +    description = "Canon InkJet printer drivers for the ${models} series.";
> +    homepage = https://www.canon.co.uk/support/consumer_products/products/printers/inkjet/pixma_ip_series/pixma_ip7250.html?type=drivers&language=&os=linux;
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ turion ];

Thanks!
