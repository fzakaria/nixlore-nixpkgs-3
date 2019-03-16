From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 17:58:08 +0000
Message-ID: <57760.rc266209729@nixpkgs.nixlore.dev>
In-Reply-To: <57760.rc266209400@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.rc266209400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266209729
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jcal/default.nix b/pkgs/development/libraries/jcal/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "fzerorubigd";
> +    repo = "jcal";
> +    rev = "e4678bebb7efb7faa4435be3e87fc64da53e942d";
> +    sha256 = "1b2nm499wcbpp2xim30b6sazkcg901cfr75qigclschj5rns6s9w";
> +  };
> +  doCheck = true;
> +
> + # url = "https://github.com/fzerorubigd/jcal/";

Oh. i forgot to delete those lines of comments. So all comments should be removed.
