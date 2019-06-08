From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrdox: init at v1.0.0
Date: Sat, 08 Jun 2019 13:35:07 +0000
Message-ID: <62739.rc291806862@nixpkgs.nixlore.dev>
In-Reply-To: <62739.rc291055293@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev> <62739.rc291055293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739#discussion_r291806862
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/adrdox/default.nix b/pkgs/development/tools/documentation/adrdox/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "1cmh7ivxv4kpxgzhd94sahmq6xg9yznh87qnnysqcj546xyxcpd3";
> +  };
> +  buildInputs = [ dmd ];
> +
> +  installPhase = ''
> +    mkdir --parents $out/bin
> +
> +    mv doc2 $out/bin

It seems not to create the directory, I tried that but it said that the directory did not yet exist.
