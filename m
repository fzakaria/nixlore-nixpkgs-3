From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Wed, 21 Mar 2018 11:52:07 +0000
Message-ID: <33903.rc176055611@nixpkgs.nixlore.dev>
In-Reply-To: <33903.patch.9018446909cb@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.patch.9018446909cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r176055611
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-generated-packages.nix b/pkgs/top-level/lua-generated-packages.nix
> @@ -0,0 +1,603 @@
> [...]
> +    homepage = "https://github.com/neovim/lua-client/archive/0.0.1-26.tar.gz";
> +    description="Lua client to Nvim";
> +    license = {
> +      fullName = "Apache";
> +    };
> +  };
> +};
> +lpeg = buildLuaPackage rec {

The generated code here now looks cleaner then before.
