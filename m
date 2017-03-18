From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sat, 18 Mar 2017 22:31:40 +0000
Message-ID: <24002.rc106792931@nixpkgs.nixlore.dev>
In-Reply-To: <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev> <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#discussion_r106792931
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vogl/default.nix b/pkgs/development/tools/vogl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +          sha256 = "17gwd73x3lnqv6ccqs48pzqwbzjhbn41c0x0l5zzirhiirb3yh0n";
> +        };
> +
> +  nativeBuildInputs = [
> +    makeQtWrapper pkgconfig
> +  ];
> +
> +  buildInputs = [

cmake also goes in nativeBuildInputs
