From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: init at 0.2.2
Date: Sat, 14 Dec 2019 21:12:05 +0000
Message-ID: <74780.rc357938810@nixpkgs.nixlore.dev>
In-Reply-To: <74780.patch.865fc6c97b24@nixpkgs.nixlore.dev>
References: <74780@nixpkgs.nixlore.dev> <74780.patch.865fc6c97b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74780#discussion_r357938810
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25555,4 +25555,6 @@ in
>  
>    gortr = callPackage ../servers/gortr {};
>  
> +  fido2luks = callPackage ../tools/security/fido2luks {};
> +

This should be placed under the appropriate `###########` section -- just place it around the line to `fierce`, that appears to also be in tools/security, if you don't want to look for the proper section yourself :)
