From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: update lua documentation
Date: Mon, 04 Mar 2019 19:22:54 +0000
Message-ID: <55302.rc262205658@nixpkgs.nixlore.dev>
In-Reply-To: <55302.patch.8d05c66dc66d@nixpkgs.nixlore.dev>
References: <55302@nixpkgs.nixlore.dev> <55302.patch.8d05c66dc66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55302#discussion_r262205658
X-GitHub-Login: vcunat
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

You wanted to use `buildLuarocksPackage` here, I guess?
