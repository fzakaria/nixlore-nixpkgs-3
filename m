From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srandrd: init at v0.6.0
Date: Mon, 27 May 2019 13:56:36 +0000
Message-ID: <62106.rc287800470@nixpkgs.nixlore.dev>
In-Reply-To: <62106.rc287783404@nixpkgs.nixlore.dev>
References: <62106@nixpkgs.nixlore.dev> <62106.rc287783404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62106#discussion_r287800470
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/srandrd/default.nix b/pkgs/tools/X11/srandrd/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +  buildInputs = [ libX11 libXrandr libXinerama ];
> +
> +  makeFlags = "PREFIX=$(out)";
> +
> +  meta = {
> +    homepage = https://github.com/jceb/srandrd;
> +    description = "srandrd - simple randr daemon";

Please make it capitalized.
