From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-cpp: init at 0.6.2
Date: Mon, 15 Jul 2019 08:52:01 +0000
Message-ID: <64747.rc303337732@nixpkgs.nixlore.dev>
In-Reply-To: <64747.patch.06761f446129@nixpkgs.nixlore.dev>
References: <64747@nixpkgs.nixlore.dev> <64747.patch.06761f446129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64747#discussion_r303337732
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "16lclpa487yghf9019wymj419wkyx4795wv9q7539hhimajw9kpb";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {

Is there no license?
