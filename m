From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Sun, 31 May 2020 05:31:08 +0000
Message-ID: <88533.rc432911434@nixpkgs.nixlore.dev>
In-Reply-To: <88533.rc432910281@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev> <88533.rc432910281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#discussion_r432911434
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -12,7 +12,7 @@ in fetchzip {
>      unzip -j $downloadedFile \*.ttc -d $out/share/fonts/iosevka
>    '';
>  
> -  sha256 = "1dfm1888rii5kfmkxp5hnx8ycji57cbs5gazpgkxg1mnmn7i35wl";
> +  sha256 = "1hpwf4nyjl8rxwjiwmva07c0mn0pqyydxnzsvrzavydjivfqykzk";

Oh, I ran `nix-prefetch-url` incorrectly. Thanks for the catch!
