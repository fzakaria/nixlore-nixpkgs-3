From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lpeg: 1.0.1 -> 1.0.2
Date: Wed, 05 Jun 2019 08:18:23 +0000
Message-ID: <62716.rc290626495@nixpkgs.nixlore.dev>
In-Reply-To: <62716.rc290611747@nixpkgs.nixlore.dev>
References: <62716@nixpkgs.nixlore.dev> <62716.rc290611747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62716#discussion_r290626495
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -239,6 +239,25 @@ lgi = buildLuarocksPackage {
> [...]
> +    url    = https://luarocks.org/lpeg-1.0.2-1.src.rock;
> +    sha256 = "1g5zmfh0x7drc6mg2n0vvlga2hdc08cyp3hnb22mh1kzi63xdl70";
> +  };
> +  disabled = (luaOlder "5.1");
> +  propagatedBuildInputs = [ lua ];
> +
> +  meta = {
> +    homepage = "http://www.inf.puc-rio.br/~roberto/lpeg.html";

good catch. I sent him a mail. let's see. Hopefully the correct url can be picked up in the next update.
