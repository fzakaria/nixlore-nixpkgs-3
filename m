From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Thu, 05 Apr 2018 23:50:47 +0000
Message-ID: <33903.rc179630620@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r179630620
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lua.md b/doc/languages-frameworks/lua.md
> @@ -0,0 +1,262 @@
> [...]
> +
> +The `buildLuaPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-lua-package.nix`
> +The following is an example:
> +```nix
> +
> +buildLuaPackage rec {
> +  version = "3.3.1";
> +  pname = "pytest";

That one should be replaced by a proper lua example.
