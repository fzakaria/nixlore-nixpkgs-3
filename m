From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 14 Jun 2019 03:38:30 +0000
Message-ID: <63108.rc293649750@nixpkgs.nixlore.dev>
In-Reply-To: <63108.patch.b7e6161b4dec@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev> <63108.patch.b7e6161b4dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#discussion_r293649750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -3,10 +3,17 @@ ansicolors,,,,,
> [...]
>  basexx,,,,,
>  binaryheap,,,,,vcunat
> +bit32,,,,lua5_1,lblasc
> +busted,,,,,
> +cjson,lua-cjson,,,,
> +compat53,,,,,vcunat
> +coxpcall,,,1.17.0-1,,
> +cqueues,,,,,vcunat

we had some problems with cqueues previously (they had one rockspeck per lua version) but seems like you solved them in the overrides. Cool
