From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Fri, 25 Dec 2026 09:55:59 +0000
Message-ID: <606896.rc5054216016@nixpkgs.nixlore.dev>
In-Reply-To: <606896.rc5047619822@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev> <606896.rc5047619822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#discussion_r5054216016
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Added `meta.changelog` pointing at the upstream release tags (and the upstream `CHANGELOG.md` is installed alongside the app).
