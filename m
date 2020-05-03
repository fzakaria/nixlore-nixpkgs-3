From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: 5.70 -> 5.90
Date: Sun, 03 May 2020 15:58:25 +0000
Message-ID: <86635.rc419122842@nixpkgs.nixlore.dev>
In-Reply-To: <86635.patch.40fa456abbc7@nixpkgs.nixlore.dev>
References: <86635@nixpkgs.nixlore.dev> <86635.patch.40fa456abbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86635#discussion_r419122842
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter2/default.nix b/pkgs/misc/cups/drivers/cnijfilter2/default.nix
> @@ -4,11 +4,11 @@
> [...]
>  
> -  version = "5.70";
> +  version = "5.90";
>  
>    src = fetchzip {
> -    url = "http://gdlp01.c-wss.com/gds/0/0100009930/01/cnijfilter2-source-5.70-1.tar.gz";
> -    sha256 = "045zjsmaidn1m44ki6m1018gjzbj77gm234n5i2lshxpbzpyh0is";
> +    url = "http://gdlp01.c-wss.com/gds/4/0100010484/01/cnijfilter2-source-5.90-1.tar.gz";

Can we change the `url` to `"https://gdlp01.c-wss.com/gds/4/0100010484/01/${pname}-source-${version}-1.tar.gz";` (note the https and quotes)

And maybe change the `homepage`  at the end of the file to something more recent, for example `"https://asia.canon/en/support/0101048401"` (note the quotes)

Thank you!
