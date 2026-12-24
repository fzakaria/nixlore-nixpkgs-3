From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Thu, 24 Dec 2026 15:11:23 +0000
Message-ID: <606896.rc5047619822@nixpkgs.nixlore.dev>
In-Reply-To: <606896.patch.b457b3ff607c@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev> <606896.patch.b457b3ff607c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#discussion_r5047619822
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224151123.CYhbfFapWgHqaJDlMBepLRfoXURM0H1qpp_QrUPfaOI@z>

> diff --git a/pkgs/by-name/ne/neutarr/package.nix b/pkgs/by-name/ne/neutarr/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    description = "Automated missing media hunter and quality upgrader for *arr apps";
> +    homepage = "https://github.com/I-am-PUID-0/NeutArr";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ nimakalantar ];
> +    platforms = lib.platforms.unix;
> +    mainProgram = "neutarr";
> +  };
> +})

please add a changelog
