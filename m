From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: guix: init at 0.15.0
Date: Mon, 09 Jul 2018 10:35:21 +0000
Message-ID: <43221.rc200955945@nixpkgs.nixlore.dev>
In-Reply-To: <43221.patch.b17e81842042@nixpkgs.nixlore.dev>
References: <43221@nixpkgs.nixlore.dev> <43221.patch.b17e81842042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43221#discussion_r200955945
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +  ];
> +
> +  buildInputs = [

`nix` is also a required buildInput
