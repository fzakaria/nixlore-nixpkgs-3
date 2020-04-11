From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qxw: init at 20190909
Date: Sat, 11 Apr 2020 19:25:47 +0000
Message-ID: <82175.rc407101346@nixpkgs.nixlore.dev>
In-Reply-To: <82175.patch.56cb90bddf1a@nixpkgs.nixlore.dev>
References: <82175@nixpkgs.nixlore.dev> <82175.patch.56cb90bddf1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82175#discussion_r407101346
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qxw/default.nix b/pkgs/applications/editors/qxw/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +            /mkdir -p/d;
> +            s/cp -a/install -D/;
> +            s,/usr/games,/bin,' Makefile
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A program to help create and publish crosswords";
> +    homepage    = https://www.quinapalus.com/qxw.html;

```suggestion
    homepage    = "https://www.quinapalus.com/qxw.html";
```
NixOS/rfcs#45
