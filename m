From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: update lua documentation
Date: Fri, 08 Mar 2019 04:38:08 +0000
Message-ID: <55302.rc263663180@nixpkgs.nixlore.dev>
In-Reply-To: <55302.rc262205658@nixpkgs.nixlore.dev>
References: <55302@nixpkgs.nixlore.dev> <55302.rc262205658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55302#discussion_r263663180
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
> @@ -0,0 +1,237 @@
> [...]
> +
> +
> +#### `buildLuarocksPackage` function
> +
> +The `buildLuarocksPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-lua-package.nix`
> +The following is an example:
> +```nix
> +luaexpat = buildLuaPackage rec {

yes. Fixed.
