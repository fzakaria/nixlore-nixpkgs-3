From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-standard-fonts: init at d36727d
Date: Sun, 31 Mar 2019 07:27:10 +0000
Message-ID: <57943.rc270653374@nixpkgs.nixlore.dev>
In-Reply-To: <57943.rc270645149@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev> <57943.rc270645149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943#discussion_r270653374
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "morealaz";
> +    repo = "ir-standard-fonts";
> +    rev = "d36727d6c38c23c01b3074565667a2fe231fe18f";
> +    sha256 = "1ks9q1r1gk2517yfr1fbgrdbgw0w97i4am6jqn5ywpgm2xd03yg1";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/ir-standard-fonts

Why?
