From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Tue, 19 Nov 2019 17:28:37 +0000
Message-ID: <73764.rc348064449@nixpkgs.nixlore.dev>
In-Reply-To: <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r348064449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplugin/default.nix b/pkgs/shells/zsh/zplugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0qqv5p19s8jb06d6h55dm4acji9x2rpxb2ni3h7fb0q43iz6y85w";
> +  };
> +  # adapted from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=zsh-zplugin-git
> +  dontBuild = true;
> +  installPhase = ''
> +    outdir="$out/share/$pname

```suggestion
    outdir="$out/share/$pname"
```
