From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sat, 10 Mar 2018 20:40:13 +0000
Message-ID: <36428.rc173634140@nixpkgs.nixlore.dev>
In-Reply-To: <36428.patch.388a0eeec9b0@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev> <36428.patch.388a0eeec9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#discussion_r173634140
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    url = "http://www.gust.org.pl/projects/e-foundry/latin-modern/download/lm2.004otf.zip";
> +    sha256 = "1mc88fbhfd2wki2vr700pgv96smya6d1z783xs3mfy138yb6ga2p";
> +    stripRoot = false;
> +  };
> +  lm-math = fetchzip {
> +    url = "http://www.gust.org.pl/projects/e-foundry/lm-math/download/latinmodern-math-1959.zip";
> +    sha256 = "15l3lxjciyjmbh0q6jjvzz16ibk4ij79in9fs47qhrfr2wrddpvs";
> +    stripRoot = false;

What’s the purpose of this `stripRoot` here?
