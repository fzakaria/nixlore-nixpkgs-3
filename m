From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: init at 0.2.2
Date: Sun, 15 Dec 2019 08:58:26 +0000
Message-ID: <74780.rc357963550@nixpkgs.nixlore.dev>
In-Reply-To: <74780.rc357938810@nixpkgs.nixlore.dev>
References: <74780@nixpkgs.nixlore.dev> <74780.rc357938810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74780#discussion_r357963550
X-GitHub-Login: prusnak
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

Fixed in 2aeb4336b715d7cd938a14afe1e38f46d6543732
