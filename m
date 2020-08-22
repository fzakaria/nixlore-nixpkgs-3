From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: init
Date: Sat, 22 Aug 2020 06:38:03 +0000
Message-ID: <86807.rc475054665@nixpkgs.nixlore.dev>
In-Reply-To: <86807.patch.38aadfbbad49@nixpkgs.nixlore.dev>
References: <86807@nixpkgs.nixlore.dev> <86807.patch.38aadfbbad49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86807#discussion_r475054665
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "VHDL to Verilog converter";
> +    homepage = "https://github.com/ldoolitt/vhd2vl";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ matthuszagh ];
> +    platforms = platforms.all;

```suggestion
```

This is the default.
