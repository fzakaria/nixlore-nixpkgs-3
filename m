From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Mon, 24 Jun 2019 22:34:23 +0000
Message-ID: <63738.rc296942656@nixpkgs.nixlore.dev>
In-Reply-To: <63738.r253692316@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.r253692316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r296942656
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/v/default.nix b/pkgs/development/compilers/v/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +        mkdir -p $out/{bin,share}
> +        ./vc -o $out/bin/v .
> +        cp -r ../examples $out/share
> +    '';
> +
> +    meta = with stdenv.lib; {
> +        homepage = "https://vlang.io/";
> +        description = "Simple, fast, safe, compiled language for developing maintainable software ";

```suggestion
        description = "Simple, fast, safe, compiled language for developing maintainable software";
```
