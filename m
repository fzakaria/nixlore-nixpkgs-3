From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: init at 1.17.1
Date: Wed, 26 Feb 2020 08:22:33 +0000
Message-ID: <80610.rc384332836@nixpkgs.nixlore.dev>
In-Reply-To: <80610.rc383030466@nixpkgs.nixlore.dev>
References: <80610@nixpkgs.nixlore.dev> <80610.rc383030466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80610#discussion_r384332836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      --set LD_LIBRARY_PATH ${rpath}
> +  '';
> +
> +  meta = {
> +    maintainers = with stdenv.lib.maintainers; [ xavierzwirtz ];
> +    description = "A data management tool that enables working with SQL Server, Azure SQL DB and SQL DW";
> +    homepage = https://docs.microsoft.com/en-us/sql/azure-data-studio/download-azure-data-studio;
> +    license = lib.licenses.unfreeRedistributable;

My comment was a mistake, that's why I've marked it as resolved, sorry for the misunderstanding.
