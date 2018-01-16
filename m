From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hll2390dw-cups: init at 4.0.0-1
Date: Tue, 16 Jan 2018 23:52:49 +0000
Message-ID: <33919.rc161922192@nixpkgs.nixlore.dev>
In-Reply-To: <33919.patch.22de8e19178b@nixpkgs.nixlore.dev>
References: <33919@nixpkgs.nixlore.dev> <33919.patch.22de8e19178b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33919#discussion_r161922192
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19765,6 +19765,8 @@ with pkgs;
>  
>    canon-cups-ufr2 = callPackage ../misc/cups/drivers/canon { };
>  
> +  hll2390dw-cups = callPackage ../misc/cups/drivers/hll2390dw-cups { };

Directory name mismatch? - the `default.nix` added here seems to live in ` pkgs/misc/drivers/hll2390dw/default.nix`
