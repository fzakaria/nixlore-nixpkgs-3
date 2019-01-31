From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Thu, 31 Jan 2019 08:14:25 +0000
Message-ID: <54978.rc252568281@nixpkgs.nixlore.dev>
In-Reply-To: <54978.patch.8cd85ffece9a@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev> <54978.patch.8cd85ffece9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#discussion_r252568281
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -0,0 +1,112 @@
> +{ pkgs, ... }@args:
> +self: super:
> +# can't we do without the rec ? there ?
> +# in haskell/configuration-common. il y a haskellLib instead

Peut-être cette ligne n'était pas traduite complement…
