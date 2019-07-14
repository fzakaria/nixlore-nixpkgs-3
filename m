From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalyr: init at git-20190628
Date: Sun, 14 Jul 2019 16:59:17 +0000
Message-ID: <64721.rc303252756@nixpkgs.nixlore.dev>
In-Reply-To: <64721.patch.a8d5f7a26e49@nixpkgs.nixlore.dev>
References: <64721@nixpkgs.nixlore.dev> <64721.patch.a8d5f7a26e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64721#discussion_r303252756
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalyr/default.nix b/pkgs/development/python-modules/scalyr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  dontBuild = true;
> +  
> +  buildInputs = [ python ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin/"
> +    cp scalyr $out/bin/

think you can use install here
