From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: update lua documentation
Date: Sun, 07 Jun 2020 06:59:54 +0000
Message-ID: <55302.rc436332448@nixpkgs.nixlore.dev>
In-Reply-To: <55302.patch.8d05c66dc66d@nixpkgs.nixlore.dev>
References: <55302@nixpkgs.nixlore.dev> <55302.patch.8d05c66dc66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55302#discussion_r436332448
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
> @@ -0,0 +1,252 @@
> [...]
> +# User's Guide to Lua Infrastructure
> +
> +## Using Lua
> +
> +### Overview of Lua
> +
> +Several versions of the Lua interpreter are available: luajit, lua 5.1, 5.2, 5.3.
> +The attribute `lua` refers to the default interpreter, it is also possible to refer to specific versions, e.g. `lua_52` refers to Lua 5.2.

s/lua_52/lua5_2/
