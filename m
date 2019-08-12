From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: init at 2.4.2.
Date: Mon, 12 Aug 2019 12:12:23 +0000
Message-ID: <66508.rc312893244@nixpkgs.nixlore.dev>
In-Reply-To: <66508.rc312873553@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev> <66508.rc312873553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508#discussion_r312893244
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "1wcvk68fwyfba3kcin6fl0ifwf9mr8r914kq132nk96ga625j8b1";
> +  };
> +
> +  phases = "installPhase";
> +
> +  installPhase = ''
> +  mkdir -p $out/opt

I will do it.
