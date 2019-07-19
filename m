From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 19 Jul 2019 03:32:31 +0000
Message-ID: <64536.rc305190775@nixpkgs.nixlore.dev>
In-Reply-To: <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev> <64536.patch.90e2e171e506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#discussion_r305190775
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    # Also, create alias for sane usage from commandline, sheesh:
> +    ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple and modern GTK eBook reader";
> +    homepage = "https://johnfactotum.github.io/foliate/";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

looking at code preambles.
