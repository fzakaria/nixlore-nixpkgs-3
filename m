From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: init at 2.4.2.
Date: Mon, 12 Aug 2019 12:12:01 +0000
Message-ID: <66508.rc312893126@nixpkgs.nixlore.dev>
In-Reply-To: <66508.rc312873464@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev> <66508.rc312873464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508#discussion_r312893126
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  installPhase = ''
> +  mkdir -p $out/opt
> +  cp -r $src $out/opt/zplug
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A next-generation plugin manager for zsh.";

Got it.
