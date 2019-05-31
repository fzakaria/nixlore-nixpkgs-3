From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: add aarch64-linux to platforms
Date: Fri, 31 May 2019 22:41:38 +0000
Message-ID: <62334.rc289570952@nixpkgs.nixlore.dev>
In-Reply-To: <62334.rc289568163@nixpkgs.nixlore.dev>
References: <62334@nixpkgs.nixlore.dev> <62334.rc289568163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62334#discussion_r289570952
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -219,7 +219,7 @@ pythonPackages.buildPythonApplication {
>      license = if withPlugin
>        then licenses.unfree
>        else with licenses; [ mit bsd2 gpl2Plus ];
> -    platforms = [ "i686-linux" "x86_64-linux" "armv6l-linux" "armv7l-linux" ];
> +    platforms = [ "i686-linux" "x86_64-linux" "armv6l-linux" "armv7l-linux" "aarch64-linux" ];

hmm, I think I did miss some places, yeah.
