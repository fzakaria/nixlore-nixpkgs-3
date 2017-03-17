From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emem: 0.2.41 -> 0.2.42
Date: Fri, 17 Mar 2017 16:46:55 +0000
Message-ID: <23976.rc106694844@nixpkgs.nixlore.dev>
In-Reply-To: <23976.patch.dbee6b6ef8c1@nixpkgs.nixlore.dev>
References: <23976@nixpkgs.nixlore.dev> <23976.patch.dbee6b6ef8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23976#discussion_r106694844
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/emem/default.nix b/pkgs/applications/misc/emem/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
> -    sha256 = "0pg7m4fyrcbm8d5nj96xvvh1cvml501rw34hniqq384waifr2kqs";
> +    sha256 = "0zm3sqgbiaj44nkgkjiifxwwyrcjs42nry6zmbg3dnnpd0v82v8j";
>    };
>  
>    buildInputs = [ ];

If there is no buildinputs I'd remove the line
