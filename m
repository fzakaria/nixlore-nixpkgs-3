From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lv: init at 4.51
Date: Sun, 08 Sep 2019 02:54:38 +0000
Message-ID: <66629.rc321989765@nixpkgs.nixlore.dev>
In-Reply-To: <66629.rc319919303@nixpkgs.nixlore.dev>
References: <66629@nixpkgs.nixlore.dev> <66629.rc319919303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66629#discussion_r321989765
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/lv/default.nix b/pkgs/tools/text/lv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "4.51";
> +
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/l/${pname}/${pname}_${version}.orig.tar.gz";
> +    sha256 = "0yf3idz1qspyff1if41xjpqqcaqa8q8icslqlnz0p9dj36gmm5l3";
> +  };
> +
> +  makeFlags = [ "prefix=$(out)" ];

Done!
