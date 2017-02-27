From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: init at 2.0.3
Date: Mon, 27 Feb 2017 09:26:56 +0000
Message-ID: <23229.rc103164270@nixpkgs.nixlore.dev>
In-Reply-To: <23229.rc103143616@nixpkgs.nixlore.dev>
References: <23229@nixpkgs.nixlore.dev> <23229.rc103143616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23229#discussion_r103164270
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  unpackPhase = ''
> +    tar xf ${src}
> +    cd ${name}
> +  '';
> +  configurePhase = "";
> +  buildPhase = "";
> +  installPhase = ''
> +    ./build.py install --prefix=$out

Ok. I've switched to python2 and modified the patch.
