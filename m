From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.alerta-server: refactor fix broken build
Date: Fri, 11 Sep 2020 09:24:59 +0000
Message-ID: <76789.rc486903870@nixpkgs.nixlore.dev>
In-Reply-To: <76789.patch.62d6a1b57132@nixpkgs.nixlore.dev>
References: <76789@nixpkgs.nixlore.dev> <76789.patch.62d6a1b57132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76789#discussion_r486903870
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [
> +    luajit
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python wrapper around Lua and LuaJIT";
> +    homepage = https://github.com/scoder/lupa;

```suggestion
    homepage = "https://github.com/scoder/lupa";
```

https://github.com/NixOS/rfcs/pull/45
