From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: unstabled-2018-11-19 -> 1.1.1
Date: Sun, 07 Apr 2019 23:38:17 +0000
Message-ID: <59139.rc272857672@nixpkgs.nixlore.dev>
In-Reply-To: <59139.patch.0c81d37b69d3@nixpkgs.nixlore.dev>
References: <59139@nixpkgs.nixlore.dev> <59139.patch.0c81d37b69d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59139#discussion_r272857672
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookworm/default.nix b/pkgs/applications/office/bookworm/default.nix
> @@ -1,22 +1,25 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      bash
>      gobject-introspection
>      libxml2
> -    meson
> +    cmake

Now using meson?
