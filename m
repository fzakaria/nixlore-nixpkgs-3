From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcm: init at 201710
Date: Wed, 14 Mar 2018 08:47:47 +0000
Message-ID: <36928.rc174386198@nixpkgs.nixlore.dev>
In-Reply-To: <36928.patch.33287099183d@nixpkgs.nixlore.dev>
References: <36928@nixpkgs.nixlore.dev> <36928.patch.33287099183d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36928#discussion_r174386198
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcm/default.nix b/pkgs/os-specific/linux/pcm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "02rq8739zwwbfrhagvcgf6qpmnswxl9b0qsld26rg6zp91v2npbj";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [ ];
> +
> +  buildPhase = ''

I think this is the default behavior of the build phase. So you could also remove this.
